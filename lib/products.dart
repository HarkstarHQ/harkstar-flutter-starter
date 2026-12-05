import 'package:flutter/material.dart';

/// The shop's catalogue. A real app would load it from its own backend.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.emoji,
    required this.tint,
    required this.description,
  });

  final String id;
  final String name;
  final double price;
  final String emoji;
  final Color tint;
  final String description;
}

const currency = 'USD';

const products = <Product>[
  Product(
    id: 'mug-amber',
    name: 'Amber mug',
    price: 18,
    emoji: '☕',
    tint: Color(0xFFFDF3E7),
    description: 'Stoneware, 350 ml, glazed in the colour of a late afternoon.',
  ),
  Product(
    id: 'tote-canvas',
    name: 'Canvas tote',
    price: 24,
    emoji: '👜',
    tint: Color(0xFFEEF4EA),
    description: 'Heavy cotton canvas with an inside pocket for the things you always lose.',
  ),
  Product(
    id: 'notebook-dot',
    name: 'Dot-grid notebook',
    price: 12,
    emoji: '📓',
    tint: Color(0xFFEAF0FA),
    description: '160 pages of 100 gsm paper that lies flat and takes a fountain pen.',
  ),
  Product(
    id: 'candle-cedar',
    name: 'Cedar candle',
    price: 22,
    emoji: '🕯️',
    tint: Color(0xFFF6EFE8),
    description: 'Soy wax, cedar and a little smoke. Forty hours of burn.',
  ),
  Product(
    id: 'plant-pothos',
    name: 'Golden pothos',
    price: 16,
    emoji: '🪴',
    tint: Color(0xFFECF6EE),
    description: 'The plant that forgives you. In a 12 cm nursery pot.',
  ),
  Product(
    id: 'socks-wool',
    name: 'Wool socks',
    price: 14,
    emoji: '🧦',
    tint: Color(0xFFF8ECEE),
    description: 'Merino blend, reinforced heel, one pair.',
  ),
];

Product? findProduct(String? id) {
  for (final product in products) {
    if (product.id == id) return product;
  }
  return null;
}

String formatPrice(double amount) => '\$${amount.toStringAsFixed(2)}';
