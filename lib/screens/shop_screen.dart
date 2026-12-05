import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../products.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverToBoxAdapter(
              child: Text(
                "Open a product, add it to your cart, then leave. That's the moment an abandoned-cart "
                'campaign is for.',
                style: text.bodyMedium?.copyWith(color: Colors.black54),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.78,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => context.go('/product/${product.id}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: product.tint, borderRadius: BorderRadius.circular(16)),
                          child: Center(child: Text(product.emoji, style: const TextStyle(fontSize: 56))),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(product.name, style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(formatPrice(product.price), style: text.bodyMedium),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
