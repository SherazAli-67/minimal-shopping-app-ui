import 'package:flutter/foundation.dart';

class ProductDetailsProvider extends ChangeNotifier {
  ProductDetailsProvider({bool isFavorite = false}) : _isFavorite = isFavorite;

  int _selectedSizeIndex = 2;
  int _carouselIndex = 0;
  bool _isFavorite;

  int get selectedSizeIndex => _selectedSizeIndex;
  int get carouselIndex => _carouselIndex;
  bool get isFavorite => _isFavorite;

  void selectSize(int index) {
    _selectedSizeIndex = index;
    notifyListeners();
  }

  void setCarouselIndex(int index) {
    _carouselIndex = index;
    notifyListeners();
  }

  void toggleFavorite() {
    _isFavorite = !_isFavorite;
    notifyListeners();
  }
}
