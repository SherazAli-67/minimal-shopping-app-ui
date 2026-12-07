import 'package:flutter/foundation.dart';

class HomeProvider extends ChangeNotifier {
  int _selectedCategoryIndex = 1;

  int get selectedCategoryIndex => _selectedCategoryIndex;

  void selectCategory(int index) {
    _selectedCategoryIndex = index;
    notifyListeners();
  }
}
