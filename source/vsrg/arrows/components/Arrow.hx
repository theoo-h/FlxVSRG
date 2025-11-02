package vsrg.arrows.components;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import vsrg.data.Chart.ChartArrow;

final class Arrow extends FlxSprite implements IArrow
{
	public var column:UInt;
	public var player:UInt;
	public var time:Float;

	public var hold:Hold;

	public var directionID(get, never):String;

	inline function get_directionID()
		return ArrowField.DIRECTIONS[column];

	public function set(chartArrow:ChartArrow)
	{
		column = chartArrow.column;
		player = chartArrow.player;
		time = chartArrow.time;

		return this;
	}

	public function loadAnimations(atlas:FlxAtlasFrames)
	{
		frames = atlas;

		animation.addByPrefix('idle', 'a:$directionID', 24, true);
		return this;
	}
}
