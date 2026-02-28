import 'package:flutter/cupertino.dart';
import 'package:quickwash/features/cart/cart_screen.dart';
import '../features/catergory/category_screen.dart';
import '../features/home/home_screen.dart';

class AppRoutes {

  static const home = "/";
  static const category = "/category";
  static const cart = "/cart";
  static Map<String, WidgetBuilder>routes = {
    home: (_) => const HomeScreen(),
    category:(_) => const CategoryScreen(),
    cart:(_) => const CartScreen(),

  };
}