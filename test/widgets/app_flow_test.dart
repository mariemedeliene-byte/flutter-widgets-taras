import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr05_widgets/main.dart';
import 'package:pr05_widgets/widgets/animated_counter.dart';

void main() {
  testWidgets('AnimatedCounter increments and stops at max', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: AnimatedCounter(maxValue: 2))),
    ));
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    final add = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.add),
    );
    expect(add.onPressed, isNull);
  });

  testWidgets('adding product to cart shows badge on catalog tab',
      (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Каталог').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
  });
}
