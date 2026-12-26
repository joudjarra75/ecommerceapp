import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/products/model/product_model.dart';

class ProductDetails extends StatelessWidget {
  Product product;
  ProductDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(product.name),
            Text(product.price.toString()),
            //name
            // price
          ],
        ),
      ),
    );
  }
}
