

thisProcess.nowExecutingPath.postln;
(thisProcess.nowExecutingPath.pathOnly ++ "data/*.scd").pathMatch;
//:
w = Window("Select a data file:");
w.view.layout = VLayout(
	StaticText().string_("Select a data file:"),
	l = ListView();
);
d = (thisProcess.nowExecutingPath.pathOnly +/+ "data");
l.items = (d ++ "/*.scd").pathMatch collect: _.fileName;
l.selectedStringColor = Color.yellow;
l.font = Font("Helvetica", 26);
l.enterKeyAction = { | me |
	var r, g, b;
	"POSTING".postln;
	~path = (d +/+ me.item);
	~path.postln;
	~dataString = File.readAllString(~path);
	~dataString.postln;
	~dataLines = ~dataString.split(Char.nl);
	~dataLines do: _.postln;
	~dataLines = ~dataLines[1..];
	// ~dataLines.first.split($,).postln;
	~dataItems = ~dataLines.collect({|l| l.split($,) });
	~dataColumns = ~dataItems.flop;
	#r, g, b = ~dataColumns[5..7];
	~red = r;
	~green = g;
	~blue = b;
};	// ~dataColumns do: _.postln;
w.front;
//:

~red;
~green;
~blue;


	~dataColumns = ~dataItems.flop;
~dataColumns[5];


~dataItems;
~dataItems.first[0]
~dataItems.flop[7];

~dataColumns;
~dataColumns.first;
~dataColumns.first.size;
~dataColumns.first.first;
~dataColumns[8];
~dataColumns



//
Dialog.openPanel({ | paths |
	paths.postln;
});

//

Dialog.openPanel({ | path |
	var file, code;
	"the path is:".postln;
	path.postln;
	file = File.open(path, "r");
	code = file.readAllString;
	"THE CODE IS LIKE THIS:".postln;
	code.postln;

	"\n\nThis was the complete code.".postln;
});

//
f = { | path |
	var file, code;
	"the path is:".postln;
	path.postln;
	file = File.open(path, "r");
	code = file.readAllString;
	"THE CODE IS LIKE THIS:".postln;
	code.postln;
	c = code;
	"\n\nThis was the complete code.".postln;
};
f.("C:/Users/nathe/OneDrive/Desktop/SuperCollider/color2lAsp.scd")

c
f


t = c.split(Char.nl);
t.first;
~l1 = t[1];|
~l1values = ~l1.split($,);
~l1values.first;
~l1values[0];
~l1values[4];
~l1values[5];
~l1values[5..7];

~lines = c.split(Char.nl);

~rgbtext = ~lines collect: { | l |
	l.split($,);
}

~rgbtext.first;
~rgbtext[1]
~rgbtext[2];

~rgbtext[1..] do: _.postln;

~rgbtext[1..].flop do: _.postln;

~red = ~rgbtext[1..].flop[5];
~green = ~rgbtext[1..].flop[6];
~blue = ~rgbtext[1..].flop[7];







f