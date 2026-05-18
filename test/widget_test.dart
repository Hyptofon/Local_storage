import 'package:flutter_test/flutter_test.dart';
import 'package:lr09_local_storage/app_bootstrap.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('renders empty todo list after storage load', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    final app = await AppBootstrap.build();

    await tester.pumpWidget(app);
    await tester.pumpAndSettle();

    expect(find.text('My Todo List'), findsOneWidget);
    expect(find.text('No tasks yet!'), findsOneWidget);
    expect(find.text('Data loaded successfully'), findsOneWidget);
  });
}
