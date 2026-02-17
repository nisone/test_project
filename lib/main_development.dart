import 'package:naija_impact/app/app.dart';
import 'package:naija_impact/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
