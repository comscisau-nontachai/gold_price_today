import 'package:flutter/material.dart';
import 'package:gold_price_today/routes/app_route.dart';
import 'package:gold_price_today/shared/themes/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ทองวันนี้",
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.gold,
      routes: AppRoute.routes,
    );
  }
}
