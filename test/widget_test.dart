// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tugade_burger_menu/main.dart';

void main() {
  testWidgets('Burgerland menu and chat work', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('BURGERLAND BAR'), findsOneWidget);
    expect(find.text('HAWAIIAN BURGER'), findsOneWidget);
    expect(find.text('₱79.00'), findsOneWidget);
    expect(
      find.text(
        'Grilled beef patty, pineapple, lettuce, tomato and house sauce.',
      ),
      findsOneWidget,
    );
    expect(find.text('BURGER Menu'), findsNothing);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('chat_icon')));
    await tester.pumpAndSettle();
    expect(find.text('Pop Up Chat'), findsOneWidget);
    expect(find.text('Dummy Conversation Only'), findsNothing);

    await tester.enterText(find.byKey(const Key('chat_text_field')), 'Hello');
    await tester.tap(find.byKey(const Key('chat_send_button')));
    await tester.pump();
    expect(find.text('Hello'), findsOneWidget);
  });
}
