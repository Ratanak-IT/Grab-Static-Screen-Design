import 'package:flutter_test/flutter_test.dart';
import 'package:grabpage/main.dart';
import 'package:grabpage/widgets/floating_nav_overlay.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Static Grab UI renders and hides nav + button when scrolling', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const GrabApp());
    await tester.pumpAndSettle();

    expect(find.text('Search places'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('ABA PAY'), findsOneWidget);
    expect(find.text('Ride to airport'), findsOneWidget);
    expect(find.text('Request Now'), findsOneWidget);
    expect(find.text('Pasta Corner - Bak Khaeng'), findsOneWidget);
    expect(find.text('Ai-Cha & Zhengda RUFA'), findsOneWidget);
    expect(find.text('Tube Coffee - Toul Kork'), findsOneWidget);
    expect(find.text('Lucky Supermarket - Express'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);

    expect(
      tester
          .widget<FloatingNavOverlay>(find.byType(FloatingNavOverlay))
          .isVisible,
      isTrue,
    );

    await tester.drag(find.text('Mart'), const Offset(-200, 0));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FloatingNavOverlay>(find.byType(FloatingNavOverlay))
          .isVisible,
      isTrue,
    );

    await tester.drag(find.text('Request Now'), const Offset(-200, 0));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
    await tester.pumpAndSettle();

    expect(find.text('Search places'), findsNothing);
    expect(
      tester
          .widget<FloatingNavOverlay>(find.byType(FloatingNavOverlay))
          .isVisible,
      isFalse,
    );

    // Partial scroll up keeps top header hidden, while footer reappears right away.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 120));
    await tester.pumpAndSettle();

    expect(find.text('Search places'), findsNothing);
    expect(
      tester
          .widget<FloatingNavOverlay>(find.byType(FloatingNavOverlay))
          .isVisible,
      isTrue,
    );

    // Scrolling back to the top reveals top header and nav + button again.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 300));
    await tester.pumpAndSettle();

    expect(find.text('Search places'), findsOneWidget);
    expect(
      tester
          .widget<FloatingNavOverlay>(find.byType(FloatingNavOverlay))
          .isVisible,
      isTrue,
    );
  });
}
