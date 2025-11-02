package vsrg.arrows.components;

import flixel.FlxG;
import flixel.group.FlxContainer.FlxTypedContainer;
import haxe.ds.Vector;
import vsrg.data.Chart.ChartArrow;

// este es un buffer que controlara todas las notas de una sola columna
class LaneBuffer extends FlxTypedContainer<Arrow>
{
	var _rawArrows:Vector<ChartArrow>;
	var _rIndex:Int = 0;

	var receptor:Receptor;
	var parent:ArrowField;

	var _arrowPool:Vector<Arrow>;

	var _poolSize:Int = 0; // posicion/tamaño actual
	var _poolCapacity:Int = 0; // capacida total

	public function new(receptor:Receptor, parent:ArrowField)
	{
		super();

		this.receptor = receptor;
		this.parent = parent;

		parent._context.playback.onBeat.add(b ->
		{
			if (!_pressing)
				receptor.animation.play('static');
		});

		_poolCapacity = 32; // tamaño inicial del pool
		_arrowPool = new Vector(_poolCapacity);
	}

	public function generate(chartArrows:Vector<ChartArrow>)
	{
		_rawArrows = chartArrows;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		_tap = false;

		@:privateAccess
		final time = parent._context.playback.time;

		// generar flechas
		if (_rIndex >= _rawArrows.length - 1)
			return;

		while (_rawArrows[_rIndex].time - time <= Constants.SPAWN_WINDOW)
		{
			var note = genArrow(_rawArrows[_rIndex]);
			add(note);

			_rIndex++;
		}

		// desaparecer notas ya pasadas
		while (members.length > 0 && getDistance(members[0]) < -Constants.DISPOSE_WINDOW)
		{
			final arrow = members[0];

			remove(arrow, true);
			arrow.kill();

			__addPool(arrow);
		}

		// actualizar posicion
		forEach(arrow ->
		{
			final distance = getDistance(arrow);
			arrow.setPosition(receptor.x + .5 * (receptor.width - arrow.width), receptor.y + .5 * (receptor.height - arrow.height) + distance);
		});
	}

	function genArrow(data:ChartArrow):Arrow
	{
		var n = __getPool();

		if (n == null)
		{
			n = new Arrow();
			n.scale.copyFrom(receptor.scale);
			n.updateHitbox();
		}
		n.set(data);
		n.loadAnimations(parent._arrowAtlas);
		n.animation.play('idle');

		return n;
	}

	private inline function __addPool(note:Arrow):Void
	{
		if (_poolSize >= _poolCapacity)
		{
			_poolCapacity *= 2;
			var newPool = new Vector<Arrow>(_poolCapacity);

			for (i in 0..._poolSize)
				newPool[i] = _arrowPool[i];

			_arrowPool = newPool;
		}

		_arrowPool[_poolSize++] = note;
	}

	private inline function __getPool():Null<Arrow>
	{
		if (_poolSize <= 0)
			return null;

		_poolSize--;
		var note = _arrowPool[_poolSize];
		note.revive();
		_arrowPool[_poolSize] = null;

		return note;
	}

	private function getDistance(arrow:Arrow)
	{
		return arrow.time - parent._context.playback.time;
	}

	var _tap:Bool = false;
	var _pressing:Bool = false;
	var _hitSmth = false;

	public function onKeyPress(e)
	{
		_tap = true;
		_pressing = true;

		var closest:Arrow = null;
		var minDist:Float = Math.POSITIVE_INFINITY;

		for (arrow in members)
		{
			var dist = getDistance(arrow);

			if (dist > Constants.HIT_WINDOW)
				break;

			if (dist < -Constants.HIT_WINDOW)
				continue;

			var absDist = dist < 0 ? -dist : dist;

			if (absDist < minDist)
			{
				minDist = absDist;
				closest = arrow;
			}
			else if (dist > minDist)
				break;
		}

		if (closest != null)
		{
			receptor.animation.play('hit');
			remove(closest, true);
			closest.kill();
			closest.destroy();
			_hitSmth = true;
		}
		else
		{
			receptor.animation.play('ghost');
		}
	}

	public function onKeyRelease(e)
	{
		_pressing = false;
		_hitSmth = false;
	}
}
