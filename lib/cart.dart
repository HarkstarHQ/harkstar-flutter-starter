import 'package:flutter/foundation.dart';

import 'analytics.dart';
import 'notifications.dart';
import 'products.dart';

class CartLine {
  CartLine(this.product, this.quantity);

  final Product product;
  int quantity;
}

/// The cart, in memory. A real app would keep it on its server, or on the device.
class Cart extends ChangeNotifier {
  final List<CartLine> _lines = [];

  List<CartLine> get lines => List.unmodifiable(_lines);
  int get count => _lines.fold(0, (sum, line) => sum + line.quantity);
  double get total => _lines.fold(0, (sum, line) => sum + line.quantity * line.product.price);

  void add(Product product) {
    final existing = _lines.where((line) => line.product.id == product.id).firstOrNull;
    final line = existing ?? CartLine(product, 0);
    if (existing == null) _lines.add(line);
    line.quantity += 1;
    notifyListeners();
    Analytics.addedToCart(product, line.quantity);
    // The moment a reminder is worth something to them: ask now, not at the first launch.
    askToNotify();
  }

  void remove(Product product) {
    _lines.removeWhere((line) => line.product.id == product.id);
    notifyListeners();
    Analytics.removedFromCart(product);
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}

final cart = Cart();
