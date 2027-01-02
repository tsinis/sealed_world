import "package:flutter/widgets.dart";

// ignore: avoid-top-level-members-in-tests, it support model.
enum FlagType({final BoxDecoration? decoration, final double height = 48}) {
  full(height: 320),
  simplified(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(4)),
    ),
  ),
  waved(height: 60),
  dual,
}
