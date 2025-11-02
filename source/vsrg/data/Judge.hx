package vsrg.data;

enum abstract Judge(UInt)
{
	public static var MARVELOUS:Judge = 22;
	public static var PERFECT:Judge = 43;
	public static var GREAT:Judge = 86;
	public static var GOOD:Judge = 128;
	public static var BAD:Judge = 181;
	public static var MISS:Judge = 250;

	public static function fromDiff(absDiff:Float):Judge
	{
		if (absDiff <= MARVELOUS)
			return MARVELOUS;
		if (absDiff <= PERFECT)
			return PERFECT;
		if (absDiff <= GREAT)
			return GREAT;
		if (absDiff <= GOOD)
			return GOOD;
		if (absDiff <= BAD)
			return BAD;
		return MISS;
	}

	public function weight():Float
	{
		return switch (this)
		{
			case MARVELOUS: 1.0;
			case PERFECT: 0.9;
			case GREAT: 0.75;
			case GOOD: 0.5;
			case BAD: 0.25;
			case MISS: 0.0;
			default: 0.0;
		}
	}

	public function toString()
	{
		return switch (this)
		{
			case MARVELOUS: "MARVELOUS";
			case PERFECT: "PERFECT";
			case GREAT: "GREAT";
			case GOOD: "GOOD";
			case BAD: "BAD";
			case MISS: "MISS";
			default: "UNKNOWN";
		}
	}
}
