import "package:flutter/widgets.dart";
import "package:world_flags/world_flags.dart";

const text = Text("Child");

const star = StarFlag(flagVnmProperties);
const moon = MoonFlag(flagMdvProperties, aspectRatio: 2);
const ellipse = EllipseFlag(flagJpnProperties, child: text);
const rectangle = RectangleFlag(flagCheProperties);
const triangle = TriangleFlag(flagCzeProperties, padding: EdgeInsets.zero);
const multi = MultiElementFlag(flagTurProperties, key: Key("multi"));

const List<StarFlag> stars = [star];

void main() => print([star, moon, ellipse, rectangle, triangle, multi, stars]);
