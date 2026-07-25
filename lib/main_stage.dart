import 'package:enterprise_flutter_app/bootstrap.dart';
import 'package:enterprise_flutter_app/utils/environment.dart';
import 'package:enterprise_flutter_app/main.dart';

void main() async {
  await bootstrap(EnvironmentType.stage, () => const MyApp());
}
