import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../analytics.dart';
import '../app.dart';
import '../cart.dart';
import '../products.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.id});

  final String? id;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final Product? product = findProduct(widget.id);
  bool added = false;

  @override
  void initState() {
    super.initState();
    final product = this.product;
    if (product != null) Analytics.productViewed(product);
  }

  @override
  Widget build(BuildContext context) {
    final product = this.product;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(),
      body: product == null
          ? const Padding(padding: EdgeInsets.all(20), child: Text("This product isn't in the shop any more."))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: product.tint, borderRadius: BorderRadius.circular(20)),
                    child: Center(child: Text(product.emoji, style: const TextStyle(fontSize: 96))),
                  ),
                ),
                const SizedBox(height: 20),
                Text(product.name, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(formatPrice(product.price), style: text.titleMedium?.copyWith(color: brand)),
                const SizedBox(height: 8),
                Text(product.description, style: text.bodyLarge?.copyWith(color: Colors.black87)),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () {
                    cart.add(product);
                    setState(() => added = true);
                  },
                  child: const Text('Add to cart'),
                ),
                if (added) ...[
                  const SizedBox(height: 12),
                  ListenableBuilder(
                    listenable: cart,
                    builder: (context, _) => OutlinedButton(
                      onPressed: () => context.go('/cart'),
                      child: Text('Added. Go to cart (${cart.count})'),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
