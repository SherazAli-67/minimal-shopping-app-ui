import 'package:minimal_shopping_app_ui/core/models/product_model.dart';

class CartItemModel {
  final ProductModel product;
  final int quantity;

  const CartItemModel({
    required this.product,
    this.quantity = 1,
  });

  CartItemModel copyWith({ProductModel? product, int? quantity}) => CartItemModel(
        product: product ?? this.product,
        quantity: quantity ?? this.quantity,
      );
}
