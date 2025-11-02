package vsrg.arrows.components;

import flixel.FlxSprite;
import vsrg.data.Chart.ChartArrow;

class Hold extends FlxSprite implements IArrow
{
	public var column:UInt;
	public var player:UInt;

	public var time:Float;
	public var length:UInt;

	var _body:FlxSprite;
	var _tail:FlxSprite;

	public function set(data:ChartArrow)
	{
		this.time = data.time;
		this.column = data.column;
		this.player = data.player;
	}

	static final TAIL_MS:Int = 50;
}
