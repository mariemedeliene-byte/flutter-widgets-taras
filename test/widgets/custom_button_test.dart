import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr05_widgets/widgets/custom_button.dart';

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));

void main() {
  group('CustomButton Widget Tests', () {
    testWidgets('should render text correctly', (tester) async {
      await tester.pumpWidget(wrap(const CustomButton(text: 'Зберегти')));
      expect(find.text('Зберегти'), findsOneWidget);
    });

    testWidgets('should call onPressed when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        wrap(CustomButton(text: 'Тап', onPressed: () => taps++)),
      );
      await tester.tap(find.byType(CustomButton));
      expect(taps, 1);
    });

    testWidgets('should show loading state', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        wrap(CustomButton(text: 'Тап', isLoading: true, onPressed: () => taps++)),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Тап'), findsNothing);
      await tester.tap(find.byType(CustomButton), warnIfMissed: false);
      expect(taps, 0);
    });

    testWidgets('renders every style', (tester) async {
      for (final style in CustomButtonStyle.values) {
        await tester.pumpWidget(
          wrap(CustomButton(text: style.name, style: style, onPressed: () {})),
        );
        expect(find.text(style.name), findsOneWidget);
      }
    });
  });
}
