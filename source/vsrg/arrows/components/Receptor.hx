package vsrg.arrows.components;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;

final class Receptor extends FlxSprite implements IArrow
{
	public var column:UInt;
	public var player:UInt;

	public var directionID(get, never):String;

	inline function get_directionID()
		return ArrowField.DIRECTIONS[column];

	public function loadAnimations(atlas:FlxAtlasFrames)
	{
		frames = atlas;

		animation.addByPrefix('static', 'r:$directionID:static', 24, false);
		animation.addByPrefix('ghost', 'r:$directionID:ghost', 24, false);
		animation.addByPrefix('hit', 'r:$directionID:hit', 24, false);

		animation.onFrameChange.add((_, __, ___) ->
		{
			centerOffsets();
			centerOrigin();
		});
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
