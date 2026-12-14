import 'package:flutter_test/flutter_test.dart';
import 'package:nihon_quest/main.dart';
import 'package:nihon_quest/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Nihongo Quest app smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService();
    await storage.init();

    await tester.pumpWidget(NihongoQuestApp(storage: storage));
    await tester.pump();

    // Verify Onboarding Screen title exists
    expect(find.text('Nihongo Quest'), findsOneWidget);
  });
}
