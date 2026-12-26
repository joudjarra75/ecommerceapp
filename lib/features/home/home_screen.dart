import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/route/app_route.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/features/products/data/dummy_products.dart';
import 'package:flutter_application_1/features/products/model/product_model.dart';
import 'package:flutter_application_1/features/products/screens/product_details.dart';
import 'package:flutter_application_1/features/products/widget/product_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  List<String> category = ["All", "Hijab", "Skirt", "Extenstion"];
  String selectedCategory = "All";
  String searchQuery = "";
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Product> get filteredProduct {
    final query = searchQuery.trim().toLowerCase();

    return dummyProducts.where((product) {
      final matchSearch = product.name.toLowerCase().contains(query);
      final matchCategory =
          selectedCategory == "All" || product.category == selectedCategory;
      return matchCategory && matchSearch;
    }).toList();
  }

  void resetFilter() {
    searchController.clear();
    setState(() {
      searchQuery = "";
      selectedCategory = "All";
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = filteredProduct;
    return Scaffold(
      appBar: AppBar(title: const Text('Modest Store')),
      body: Column(
        children: [
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: "Search ...",
              prefixIcon: Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      tooltip: "Clear",
                      onPressed: () {
                        searchController.clear();
                      },
                      icon: Icon(Icons.close),
                    )
                  : null,
            ),
            onChanged: (value) => setState(() {
              searchQuery = value;
            }),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: category.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: ChoiceChip(
                    showCheckmark: false,
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (value) {
                      selectedCategory = category;
                      setState(() {});
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.search_off, size: 50),
                        Text("No Products found"),
                        TextButton(
                          onPressed: resetFilter,

                          child: Text("Reset filters"),
                        ),
                        ElevatedButton(onPressed: () {}, child: Text("data")),
                        FilledButton(onPressed: () {}, child: Text("data")),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: products.length,
                    // keyboardDismissBehavior: .onDrag,
                    // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //   crossAxisCount: 2,
                    //   mainAxisSpacing: 12,
                    //   crossAxisSpacing: 12,
                    // ),
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      mainAxisExtent: 240,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: products[index],
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoute.productDetails,
                          arguments: products[index],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
