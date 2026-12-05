import 'package:flutter/material.dart';

import '../analytics.dart';
import '../cart.dart';
import '../products.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String? placed;

  void checkOut() {
    final lines = cart.lines;
    Analytics.checkoutStarted(lines, cart.total);
    // Your payment flow goes here. The purchase event follows a payment that went through.
    final orderId = 'order-${DateTime.now().millisecondsSinceEpoch}';
    Analytics.purchased(orderId, lines, cart.total);
    cart.clear();
    setState(() => placed = orderId);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final hint = text.bodySmall?.copyWith(color: Colors.black54, height: 1.4);
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.lines.isEmpty) {
            return ListView(padding: const EdgeInsets.all(20), children: [
              if (placed == null)
                const Text('Your cart is empty.')
              else
                _Panel(children: [
                  Text('Thank you. Your order is placed.', style: text.titleMedium),
                  Text(
                    "Sent as a purchase event, $placed. A campaign counts it as a conversion when it follows the "
                    "campaign's push.",
                    style: hint,
                  ),
                ]),
            ]);
          }

          return ListView(padding: const EdgeInsets.all(20), children: [
            _Panel(children: [
              for (final line in cart.lines)
                Row(children: [
                  Text(line.product.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(line.product.name, style: text.titleSmall),
                      Text('${line.quantity} × ${formatPrice(line.product.price)}', style: hint),
                    ]),
                  ),
                  TextButton(onPressed: () => cart.remove(line.product), child: const Text('Remove')),
                ]),
              const Divider(),
              Row(children: [
                Expanded(child: Text('Total', style: text.titleSmall)),
                Text(formatPrice(cart.total), style: text.titleSmall),
              ]),
            ]),
            const SizedBox(height: 16),
            FilledButton(onPressed: checkOut, child: const Text('Check out')),
            const SizedBox(height: 16),
            _Panel(color: const Color(0xFFFDF3E7), children: [
              Text('Try the abandoned cart', style: text.titleSmall),
              Text(
                'Leave without checking out and close the app. A campaign that sends to people who did '
                'add_to_cart and no purchase brings you back here: its link, harkstarshop://cart, opens this '
                'screen.',
                style: hint,
              ),
            ]),
          ]);
        },
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.children, this.color = Colors.white});

  final List<Widget> children;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: children,
      ),
    );
  }
}
