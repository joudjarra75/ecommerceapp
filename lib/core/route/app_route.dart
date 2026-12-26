import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/products/model/product_model.dart';
import 'package:flutter_application_1/features/products/screens/product_details.dart';

class AppRoute {
  static const String productDetails = '/product-details';
  static Route<dynamic>? generteRoute(RouteSettings settings) {
    switch (settings.name) {
      case productDetails:
        final product = settings.arguments;
        if (product is Product) {
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => ProductDetails(product: product),
          );
        }

        return MaterialPageRoute(
          settings: settings,
          builder: (context) => Scaffold(
            appBar: AppBar(),
            body: Center(child: Text("Invaild product data")),
          ),
        );
      default:
        return null;
    }
  }
}
