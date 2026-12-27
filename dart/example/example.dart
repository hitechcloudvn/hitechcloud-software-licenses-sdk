// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_software_licenses/hitechcloud_software_licenses.dart';

Future<void> main() async {
  final client = SoftwareLicenses();
  try {
    final result = await client.services.service();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
