import 'package:harkstar_flutter/harkstar_flutter.dart';

import 'cart.dart';
import 'products.dart';
import 'session.dart';

/// Every Harkstar call this app makes, in one place. Copy the parts you need into your own app.
///
/// The events are what an abandoned-cart campaign is built from: someone who did `add_to_cart` and
/// then no `purchase` within, say, two hours. Name events after what the person did, in one style
/// (snake_case here), and keep the names stable: campaigns and segments refer to them.
///
/// Every call returns at once and never throws. Events are sent in batches, every 10 seconds or once
/// 20 are queued, and when the app goes to the background.
abstract final class Analytics {
  /// The router's path, on every navigation (see app.dart).
  static void screen(String path) => Harkstar.screen(path);

  static void productViewed(Product product) => Harkstar.track('product_viewed', {
        'product_id': product.id,
        'name': product.name,
        'price': product.price,
        'currency': currency,
      });

  static void addedToCart(Product product, int quantity) => Harkstar.track('add_to_cart', {
        'product_id': product.id,
        'name': product.name,
        'price': product.price,
        'quantity': quantity,
        'currency': currency,
      });

  static void removedFromCart(Product product) =>
      Harkstar.track('remove_from_cart', {'product_id': product.id, 'name': product.name});

  static void checkoutStarted(List<CartLine> lines, double value) => Harkstar.track('checkout_started', {
        'item_count': _count(lines),
        'value': value,
        'currency': currency,
      });

  /// The event a campaign's results count as a conversion: give it the order's value.
  static void purchased(String orderId, List<CartLine> lines, double amount) => Harkstar.track('purchase', {
        'order_id': orderId,
        'amount': amount,
        'currency': currency,
        'item_count': _count(lines),
        'product_ids': [for (final line in lines) line.product.id],
      });

  /// On sign-in, and at every launch while someone is signed in. What they did before signing in on
  /// this install becomes theirs: a guest's cart, then the person's purchase, is one journey.
  static void signedIn(User user) => Harkstar.identify(user.id, traits: {'name': user.name, 'email': user.email});

  /// On sign-out: this install is no one's until the next sign-in, and their pushes stop here.
  static void signedOut() => Harkstar.reset();

  static int _count(List<CartLine> lines) => lines.fold(0, (sum, line) => sum + line.quantity);
}
