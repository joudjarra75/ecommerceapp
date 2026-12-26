import '../model/product_model.dart';

final black = ProductColor('Black', 0xFF243330);

final beige = ProductColor('Beige', 0xFFB9A28A);

final brown = ProductColor('Brown', 0xFF796052);

final rose = ProductColor('Rose', 0xFFB98980);

final olive = ProductColor('Olive', 0xFF777B57);

const hijabSizes = ["one size"];
const skirtSizes = ["S", "M", "L", "XL"];

List<Product> dummyProducts = [
  Product(
    id: 1,
    name: 'Classic Black Abaya',
    category: 'Extenstion',
    price: 45.0,
    image: 'assets/images/abaya_1.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 2,
    name: 'Linen Beige Abaya',
    category: 'Extenstion',
    price: 55.0,
    image: 'assets/images/abaya_2.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 3,
    name: 'Silk Rose Hijab',
    category: 'Hijab',
    price: 15.0,
    image: 'assets/images/hijab_1.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 4,
    name: 'Cotton Black Hijab',
    category: 'Hijab',
    price: 10.0,
    image: 'assets/images/hijab_2.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 5,
    name: 'Silk Olive Hijab',
    category: 'Hijab',
    price: 18.0,
    image: 'assets/images/hijab_3.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 6,
    name: 'Elegant Brown Abaya',
    category: 'Skirt',
    price: 65.0,
    image: 'assets/images/abaya_3.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: skirtSizes,
  ),
  Product(
    id: 3,
    name: 'Silk Rose Hijab',
    category: 'Hijab',
    price: 15.0,
    image: 'assets/images/hijab_1.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 4,
    name: 'Cotton Black Hijab',
    category: 'Hijab',
    price: 10.0,
    image: 'assets/images/hijab_2.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 5,
    name: 'Silk Olive Hijab',
    category: 'Hijab',
    price: 18.0,
    image: 'assets/images/hijab_3.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: hijabSizes,
  ),
  Product(
    id: 6,
    name: 'Elegant Brown Abaya',
    category: 'Skirt',
    price: 65.0,
    image: 'assets/images/abaya_3.jpg',
    colors: [black, beige, brown, rose, olive],
    sizes: skirtSizes,
  ),
];
