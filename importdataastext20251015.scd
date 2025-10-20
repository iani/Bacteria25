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
//:

File.readAllString("/Users/iani/Dev/SCdev/LibsByMe/NathalieDuboisBacteria251020/color2lAsp.scd");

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