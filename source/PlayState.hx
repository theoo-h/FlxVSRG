package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.math.FlxMath;
import flixel.util.FlxColor;
import vsrg.arrows.ArrowField;
import vsrg.core.IMusicPlayback;
import vsrg.core.Playback;
import vsrg.data.Chart;

class PlayState extends FlxState implements IMusicPlayback
{
	public var playback:Playback;

	public var arrowField:ArrowField;

	override public function create()
	{
		super.create();

		FlxG.sound.playMusic(AssetPaths.nyaw__ogg);

		camera.bgColor = 0xFF919191;

		var chart = new Chart('');

		playback = new Playback();
		playback.bpm = chart.song.bpm;
		add(playback);

		arrowField = new ArrowField(this, chart);
		add(arrowField);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
