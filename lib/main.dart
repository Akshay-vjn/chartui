import 'package:flutter/material.dart';

import 'purchase_chart.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Purchase breakup by year',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9251BE)),
        scaffoldBackgroundColor: const Color(0xFFF0F0F0),
        fontFamily: 'Arial',
      ),
      home: const Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: FittedBox(fit: BoxFit.contain, child: PurchaseChartCard()),
            ),
          ),
        ),
      ),
    );
  }
}
