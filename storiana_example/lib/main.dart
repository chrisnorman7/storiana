import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_example/gen/assets.gen.dart';

void main() {
  runGame(
    name: 'example_game',
    organisation: 'site.backstreets',
    assetKey: Assets.db,
  );
}
