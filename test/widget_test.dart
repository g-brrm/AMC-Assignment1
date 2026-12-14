import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_connect/main.dart';

void main() {
  testWidgets('starts on Home with the primary actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusConnectApp());

    expect(find.byKey(const Key('home-screen')), findsOneWidget);
    expect(find.text('Campus Connect'), findsOneWidget);
    expect(find.byTooltip('Open messages'), findsOneWidget);
    expect(find.byTooltip('Open profile'), findsOneWidget);
  });

  testWidgets('drawer opens, closes, and navigates to Messages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusConnectApp());

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('drawer-messages')), findsOneWidget);
    expect(find.byKey(const Key('drawer-profile')), findsOneWidget);

    await tester.tap(find.byKey(const Key('drawer-messages')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('messages-screen')), findsOneWidget);
    expect(find.text('Avery Santos'), findsOneWidget);
    expect(find.text('Jordan Lee'), findsOneWidget);
  });

  testWidgets('chat FAB opens the Messages screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusConnectApp());

    await tester.tap(find.byTooltip('Open messages'));
    await tester.pumpAndSettle();

    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.byKey(const Key('messages-screen')), findsOneWidget);
  });

  testWidgets('profile icon opens the sample profile', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusConnectApp());

    await tester.tap(find.byTooltip('Open profile'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('profile-screen')), findsOneWidget);
    expect(find.text('Maya Chen'), findsOneWidget);
    expect(find.text('maya.chen@campus.example'), findsOneWidget);
    expect(
      find.textContaining('curious computer science student'),
      findsOneWidget,
    );
  });
}
