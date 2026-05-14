import 'package:flutter_test/flutter_test.dart';
import 'package:toko_online/main.dart';
import 'package:toko_online/utils/app_routes.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(initialRoute: AppRoutes.login));
  });
}
