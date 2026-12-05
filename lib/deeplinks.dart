import 'products.dart';

/// Where a notification's link may take someone, as a route, or null to ignore it. A campaign's
/// deeplink is whatever it was given, so treat it as untrusted input: accept the screens you expect,
/// ignore everything else, and never hand a link to a web view or launchUrl.
///
///   harkstarshop://cart                  the cart (an abandoned-cart campaign's link)
///   harkstarshop://product/mug-amber     one product
///   harkstarshop://shop                  the shop
///   harkstarshop://account               the account screen
String? routeForDeeplink(Uri link) {
  if (link.scheme != 'harkstarshop') return null;
  final segments = link.pathSegments.where((segment) => segment.isNotEmpty).toList();

  switch (link.host) {
    case 'cart':
      return '/cart';
    case 'shop':
      return '/';
    case 'account':
      return '/account';
    case 'product':
      final id = segments.isEmpty ? null : segments.first;
      return findProduct(id) != null ? '/product/$id' : null;
  }
  return null;
}
