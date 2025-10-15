import 'package:gold_price_today/presentation/screens/home/gold_screen.dart';

class AppRoute {
  static const gold = "/price/XAU";

  static final routes = {gold: (context) => GoldScreen()};
}
