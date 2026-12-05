import 'package:flutter_test/flutter_test.dart';
import 'package:harkstar_shop/deeplinks.dart';

void main() {
  test('routes the links a campaign may carry, and nothing else', () {
    expect(routeForDeeplink(Uri.parse('harkstarshop://cart?campaign_id=cmp_1')), '/cart');
    expect(routeForDeeplink(Uri.parse('harkstarshop://product/mug-amber')), '/product/mug-amber');
    expect(routeForDeeplink(Uri.parse('harkstarshop://product/not-a-product')), isNull);
    expect(routeForDeeplink(Uri.parse('harkstarshop://shop')), '/');
    expect(routeForDeeplink(Uri.parse('https://example.com/cart')), isNull);
    expect(routeForDeeplink(Uri.parse('otherapp://cart')), isNull);
  });
}
