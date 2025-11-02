package vsrg.arrows;

import flixel.FlxBasic;
import flixel.FlxG;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxContainer.FlxTypedContainer;
import haxe.ds.IntMap;
import haxe.ds.Vector;
import lime.app.Application;
import lime.ui.KeyCode;
import vsrg.arrows.components.LaneBuffer;
import vsrg.arrows.components.Receptor;
import vsrg.core.IMusicPlayback;
import vsrg.data.Chart;

@:allow(vsrg.arrows.components.LaneBuffer)
final class ArrowField extends FlxTypedContainer<FlxBasic>
{
	public var receptors:FlxTypedContainer<Receptor>;
	public var buffers:FlxTypedContainer<LaneBuffer>;

	private var _chart:Chart;
	private var _arrowAtlas:FlxAtlasFrames;
	private var _context:IMusicPlayback;

	public function new(context:IMusicPlayback, chart:Chart)
	{
		super();

		_chart = chart;
		_context = context;

		setup();
	}

	public function setup()
	{
		_arrowAtlas = FlxAtlasFrames.fromSparrow(AssetPaths.arrows__png, AssetPaths.arrows__xml);

		receptors = new FlxTypedContainer<Receptor>();
		buffers = new FlxTypedContainer<LaneBuffer>();

		Application.current.window.onKeyDown.add(onKeyPress);
		Application.current.window.onKeyUp.add(onKeyRelease);

		for (column in 0...KEY_COUNT)
		{
			final cReceptor = new Receptor();
			cReceptor.column = column;

			cReceptor.loadAnimations(_arrowAtlas);
			cReceptor.animation.play("static");
			receptors.add(cReceptor);

			cReceptor.scale.scale(TEX_SCALING);
			cReceptor.updateHitbox();
			cReceptor.centerOffsets();

            // @formatter:off
            final off = 0 * TEX_SCALING;

            cReceptor.setPosition(
                FlxG.width * .5 + (column - KEY_COUNT * .5) * (off + 105) + off * .5,
                50
            );

			final buffer = new LaneBuffer(cReceptor, this);
			buffer.ID = column;
			buffers.add(buffer);
            // @formatter:on
		}

		var arrows = [[], [], [], []];

		for (chartArr in _chart.arrows)
		{
			arrows[chartArr.column].push(chartArr);
		}

		for (i => list in arrows)
		{
			buffers.members[i].generate(Vector.fromData(list));
		}

		add(receptors);
		add(buffers);
	}

	private var _keyRegister:IntMap<Bool> = new IntMap<Bool>();

	private function onKeyPress(code:KeyCode, _)
	{
		final id = getBufferIDFromKey(code);
		if (id < 0)
			return;

		if (_keyRegister.exists(id))
			return;

		_keyRegister.set(id, true);

		return buffers.members[id].onKeyPress(code);
	}

	private function onKeyRelease(code:KeyCode, _)
	{
		final id = getBufferIDFromKey(code);
		if (id < 0)
			return;

		_keyRegister.remove(id);

		return buffers.members[id].onKeyRelease(code);
	}

	private function getBufferIDFromKey(code:KeyCode):Int
	{
		return switch (code)
		{
			case D | LEFT:
				0;
			case F | DOWN:
				1;
			case J | UP:
				2;
			case K | RIGHT:
				3;
			case _:
				-1;
		};
	}

	// SIX SEVEEEN
	public static final TEX_SCALING:Float = 0.67;
	public static final DIRECTIONS:Vector<String> =
		{
			final _ = new Vector<String>(4);
			_.set(0, "left");
			_.set(1, "down");
			_.set(2, "up");
			_.set(3, "right");
			_;
		};

	public static final KEY_COUNT:Int = 4;
	public static final PLAYER_COUNT:Int = 1;
}
