import 'package:flutter/foundation.dart';
import 'package:minimal_shopping_app_ui/core/app_data.dart';
import 'package:minimal_shopping_app_ui/core/models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  CartProvider() : _items = List.of(AppData.cartItems);

  final List<CartItemModel> _items;
  String _promoCode = '';
  bool _promoApplied = false;

  List<CartItemModel> get items => _items;
  String get promoCode => _promoCode;
  bool get promoApplied => _promoApplied;
  double get orderTotal => AppData.orderTotal;
  double get offerAmount => _promoApplied ? AppData.offerAmount : 0;
  double get total => orderTotal - offerAmount;

  void increaseQuantity(int index) {
    final item = _items[index];
    _items[index] = item.copyWith(quantity: item.quantity + 1);
    notifyListeners();
  }

  void decreaseQuantity(int index) {
    final item = _items[index];
    if (item.quantity <= 1) return;
    _items[index] = item.copyWith(quantity: item.quantity - 1);
    notifyListeners();
  }

  void updatePromoCode(String value) {
    _promoCode = value;
    notifyListeners();
  }

  void applyPromo() {
    if (_promoCode.trim().isEmpty) return;
    _promoApplied = true;
    notifyListeners();
  }
}
