package vsrg.data;

import haxe.ds.Vector;
import moonchart.formats.BasicFormat.FormatDifficulty;
import moonchart.formats.BasicFormat;
import moonchart.formats.StepMania;
import moonchart.formats.fnf.FNFCodename;
import moonchart.formats.fnf.FNFKade;

@:forward
abstract Chart(RawChart)
{
	public function new(pathToChart:String)
	{
		var arrArr:Array<ChartArrow> = [];

		final chart = new FNFKade().fromJson(openfl.utils.Assets.getText(AssetPaths.nyaw__json));

		for (note in chart.getNotes('Hard'))
		{
			if (note.lane < 4)
				continue;
			arrArr.push({
				time: note.time,
				column: note.lane - 4,
				player: 0
			});
		}

		this = {
			arrows: arrArr,
			song: {
				name: "Nyaw",
				bpm: chart.data.song.bpm
			}
		};
	}
}

typedef RawChart =
{
	var arrows:Array<ChartArrow>;
	var song:ChartSong;
}

typedef ChartArrow =
{
	var time:Float;
	var column:UInt;
	var player:UInt;
}

typedef ChartSong =
{
	var name:String;
	var bpm:Float;
}
