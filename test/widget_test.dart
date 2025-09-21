import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:my_todo_app/main.dart';
import 'package:my_todo_app/providers/theme_provider.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        child: const MyApp(),
      ),
    );

    // Verify that the app title is displayed.
    expect(find.text('My Todos'), findsOneWidget);
  });
}
