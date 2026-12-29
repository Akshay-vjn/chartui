import 'package:chartui/main.dart';
import 'package:chartui/purchase_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Shows the reference chart and all axis labels', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Purchase breakup by year'), findsOneWidget);
    for (final label in [
      '2018',
      '2019',
      '2020',
      '50M',
      '10M',
      '5M',
      '1M',
      '1L',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(
      find.bySemanticsLabel(RegExp('Illustrative purchase chart')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Fits narrow, landscape, and desktop screens', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    for (final size in [
      const Size(320, 568),
      const Size(844, 390),
      const Size(1440, 1000),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(const MyApp());
      await tester.pump();

      final card = tester.getRect(find.byType(PurchaseChartCard));
      expect(card.left, greaterThanOrEqualTo(0));
      expect(card.top, greaterThanOrEqualTo(0));
      expect(card.right, lessThanOrEqualTo(size.width));
      expect(card.bottom, lessThanOrEqualTo(size.height));
      expect(tester.takeException(), isNull);
    }
  });
}
