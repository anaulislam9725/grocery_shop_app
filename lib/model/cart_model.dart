import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List _shopItems = [
    ["Avocado", "4.80", "assets/avocado.png", Colors.green],
    ["Apple", "6.20", "assets/apple.png", Colors.yellow],
    ["Banana", "8.00", "assets/banana.png", Colors.brown],
    ["Chicken", "15.59", "assets/chicken.png", Colors.blue],
    ["Orenge", "3.00", "assets/orange.png", Colors.purple],
    ["Water", "5.00", "assets/water.png", Colors.teal],
  ];
  List _cartItems = [];
  get shopItems => _shopItems;

  get cartItems => _cartItems;

  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
