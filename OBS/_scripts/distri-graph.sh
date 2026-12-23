#!/bin/bash

cat <<'EOD' | neato -Tsvg | convert svg:- -resize 80% distributions.png
graph distributions {
	# neato
	layout="neato";
	overlap=false;
	splines=true;

	node[width=.3, height=.3];

	# archs

	node[color=black, shape=oval];
	x86_64;
	i586;
	armv7l;
	aarch64;
	ppc64le;

	# distris

	node[shape=rectangle];

	node[color=red];
	Debian;
	d12 [label="12"];
	d13 [label="13"];
	dt  [label="testing"];
	du  [label="unstable"];

	node[color="#B3446C"];
	Raspbian;
	r12 [label="12"];

	node[color=green];
	openSUSE;
	s156 [label="Leap 15.6"];
	s160 [label="Leap 16.0"];
	sfa  [label="Factory ARM"]
	sfp  [label="Factory PowerPC"]
	sl   [label="Slowroll"];
	st   [label="Tumbleweed"];

	node[color=orange];
	xUbuntu;
	u2204 [label="22.04"];
	u2404 [label="24.04"];

	node[color=blue];
	Arch;

	node[color=gray30];
	AppImage [label="AppImage\n(Leap 15.6)"];

	# connect!
	edge[color=blue];
	Arch -- x86_64

	edge[color=gray30];
	AppImage -- x86_64;

	edge[color=red];
	d12 -- { x86_64 i586 };
	d13 -- x86_64;
	dt -- x86_64;
	du -- x86_64;

	edge[color="#B3446C"];
	r12 -- armv7l;

	edge[color=green];
	s156 -- x86_64;
	s160 -- { x86_64 aarch64 };
	sfa -- aarch64;
	sfp -- ppc64le;
	sl -- x86_64;
	st -- x86_64;

	edge[color=orange];
	u2204 -- x86_64;
	u2404 -- x86_64;

	# order!

	edge [style=dotted, color=gray];
	Debian -- {d12 d13 dt du}
	Raspbian -- {r12}
	openSUSE -- {s156 s160 sfa sfp sl st}
	xUbuntu -- {u2204 u2404}
}
EOD
