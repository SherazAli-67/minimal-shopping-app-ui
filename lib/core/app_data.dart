import 'package:minimal_shopping_app_ui/core/asset_res.dart';
import 'package:minimal_shopping_app_ui/core/models/cart_item_model.dart';
import 'package:minimal_shopping_app_ui/core/models/category_model.dart';
import 'package:minimal_shopping_app_ui/core/models/product_model.dart';
import 'package:minimal_shopping_app_ui/constants/string_const.dart';

class AppData {
  static const categories = [
    CategoryModel(id: 'all', name: 'All'),
    CategoryModel(id: 'sunglasses', name: 'Sunglasses', iconPath: AssetRes.icSparkle),
    CategoryModel(id: 'watches', name: 'Watches'),
    CategoryModel(id: 'bags', name: 'Bags & Clutches'),
    CategoryModel(id: 'jewelry', name: 'Jewelry'),
    CategoryModel(id: 'shoes', name: 'Shoes & Heels'),
    CategoryModel(id: 'scarves', name: 'Scarves & Hats'),
    CategoryModel(id: 'belts', name: 'Belts & Accessories'),
  ];

  static const sizes = ['S', 'M', 'L', 'XL', 'XXL', 'XXXL'];

  static const products = [
    ProductModel(
      id: '1',
      name: 'Casual Hoodie Brown',
      category: "Women's Outerwear",
      price: 99,
      originalPrice: 149,
      imagePath: AssetRes.product1,
      description: StringConst.productDescription,
      isFavorite: true,
    ),
    ProductModel(
      id: '2',
      name: 'Casual Hoodie Brown',
      category: "Men's Outerwear",
      price: 69,
      originalPrice: 99,
      imagePath: AssetRes.product2,
      description: StringConst.productDescription,
    ),
    ProductModel(
      id: '3',
      name: 'Casual Hoodie Brown',
      category: "Men's Outerwear",
      price: 69,
      originalPrice: 99,
      imagePath: AssetRes.product3,
      description: StringConst.productDescription,
    ),
    ProductModel(
      id: '4',
      name: 'Casual Hoodie Brown',
      category: "Women's Outerwear",
      price: 149,
      originalPrice: 199,
      imagePath: AssetRes.product4,
      description: StringConst.productDescription,
    ),
    ProductModel(
      id: '5',
      name: 'Casual Hoodie Brown',
      category: "Women's Outerwear",
      price: 99,
      originalPrice: 149,
      imagePath: AssetRes.product5,
      description: StringConst.productDescription,
    ),
    ProductModel(
      id: '6',
      name: 'Casual Hoodie Brown',
      category: "Men's Outerwear",
      price: 69,
      originalPrice: 99,
      imagePath: AssetRes.product6,
      description: StringConst.productDescription,
    ),
  ];

  static const cartItems = [
    CartItemModel(
      product: ProductModel(
        id: 'c1',
        name: 'Casual Hoodie',
        category: "Men's Outerwear",
        price: 88,
        originalPrice: 120,
        imagePath: AssetRes.productCart1,
        description: StringConst.productDescription,
      ),
    ),
    CartItemModel(
      product: ProductModel(
        id: 'c2',
        name: 'Casual Hoodie',
        category: "Women's Outerwear",
        price: 99,
        originalPrice: 140,
        imagePath: AssetRes.productCart3,
        description: StringConst.productDescription,
      ),
    ),
    CartItemModel(
      product: ProductModel(
        id: 'c3',
        name: 'Casual Hoodie',
        category: "Men's Outerwear",
        price: 149,
        originalPrice: 199,
        imagePath: AssetRes.productCart2,
        description: StringConst.productDescription,
      ),
    ),
  ];

  static const orderTotal = 336.0;
  static const offerAmount = 99.0;
  static const cartTotal = 237.0;

  static ProductModel productById(String id) => products.firstWhere(
        (p) => p.id == id,
        orElse: () => products.first,
      );
}
