import 'package:flutter/material.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/product/presentation/pages/product_detail_page.dart';

class AppRoutes {
  static const home = '/';
  static const productDetail = '/product-detail';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _materialRoute(const HomePage());
      case productDetail:
        final productId = settings.arguments as int;
        return _materialRoute(ProductDetailPage(productId: productId));
      default:
        return null;
    }
  }

  static MaterialPageRoute<dynamic> _materialRoute(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}
