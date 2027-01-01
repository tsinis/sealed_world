import "package:world_flags/world_flags.dart";

const flag = BasicFlag(
  flagGbrProperties,
  elementsBuilder: UnionJackPainter.halfWithDividers,
);

void main() => print([
  SimpleShieldPainter.outlinedWithDividers([], 1),
  SimpleShieldPainter.withDividers([], 1),
  UnionJackPainter.halfWithDividers([], 1),
  SimpleShieldPainter.outlinedWithDividers,
  SimpleShieldPainter.withDividers,
  flag,
]);
