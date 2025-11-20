import 'package:flutter/material.dart';

// --- Model Data ---

// 1. Model Kategori
class Category {
  final String id;
  final String title;
  final IconData icon;

  const Category({
    required this.id,
    required this.title,
    required this.icon,
  });
}

// 2. Model Produk
class Product {
  final String id;
  final String categoryId;
  final String name;
  final String price; // Menggunakan String untuk simulasi harga (misal: "Rp 50.000")
  final IconData icon; // Menggunakan IconData sebagai representasi visual produk

  const Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.icon,
  });
}

// --- Data Dummy ---

const DUMMY_CATEGORIES = [
  Category(
    id: 'c1',
    title: 'Makanan',
    icon: Icons.fastfood,
  ),
  Category(
    id: 'c2',
    title: 'Minuman',
    icon: Icons.local_cafe,
  ),
  Category(
    id: 'c3',
    title: 'Elektronik',
    icon: Icons.laptop_mac,
  ),
];

// DUMMY PRODUCTS DENGAN 5-6 ITEM PER KATEGORI
const DUMMY_PRODUCTS = [
  // --- Kategori 1: Makanan (c1) ---
  Product(
    id: 'p1',
    categoryId: 'c1',
    name: 'Nasi Goreng Spesial',
    price: 'Rp 25.000',
    icon: Icons.rice_bowl,
  ),
  Product(
    id: 'p2',
    categoryId: 'c1',
    name: 'Mie Ayam Jumbo',
    price: 'Rp 18.000',
    icon: Icons.ramen_dining,
  ),
  Product(
    id: 'p7',
    categoryId: 'c1',
    name: 'Sate Ayam Madura',
    price: 'Rp 35.000',
    icon: Icons.outdoor_grill,
  ),
  Product(
    id: 'p8',
    categoryId: 'c1',
    name: 'Gado-Gado Komplit',
    price: 'Rp 22.000',
    icon: Icons.restaurant,
  ),
  Product(
    id: 'p9',
    categoryId: 'c1',
    name: 'Sop Buntut Premium',
    price: 'Rp 45.000',
    icon: Icons.soup_kitchen,
  ),
  Product(
    id: 'p10',
    categoryId: 'c1',
    name: 'Burger Keju Spesial',
    price: 'Rp 30.000',
    icon: Icons.lunch_dining,
  ),

  // --- Kategori 2: Minuman (c2) ---
  Product(
    id: 'p3',
    categoryId: 'c2',
    name: 'Es Teh Manis',
    price: 'Rp 5.000',
    icon: Icons.emoji_food_beverage,
  ),
  Product(
    id: 'p4',
    categoryId: 'c2',
    name: 'Kopi Susu Dingin',
    price: 'Rp 12.000',
    icon: Icons.coffee,
  ),
  Product(
    id: 'p11',
    categoryId: 'c2',
    name: 'Jus Alpukat',
    price: 'Rp 15.000',
    icon: Icons.local_bar,
  ),
  Product(
    id: 'p12',
    categoryId: 'c2',
    name: 'Air Mineral 600ml',
    price: 'Rp 3.000',
    icon: Icons.water,
  ),
  Product(
    id: 'p13',
    categoryId: 'c2',
    name: 'Milkshake Cokelat',
    price: 'Rp 20.000',
    icon: Icons.icecream,
  ),
  Product(
    id: 'p14',
    categoryId: 'c2',
    name: 'Teh Tarik Hangat',
    price: 'Rp 10.000',
    icon: Icons.whatshot,
  ),

  // --- Kategori 3: Elektronik (c3) ---
  Product(
    id: 'p5',
    categoryId: 'c3',
    name: 'Laptop Gaming R99',
    price: 'Rp 15.000.000',
    icon: Icons.computer,
  ),
  Product(
    id: 'p6',
    categoryId: 'c3',
    name: 'Mouse Wireless A3',
    price: 'Rp 150.000',
    icon: Icons.mouse,
  ),
  Product(
    id: 'p15',
    categoryId: 'c3',
    name: 'Smartphone Xtreme',
    price: 'Rp 8.500.000',
    icon: Icons.smartphone,
  ),
  Product(
    id: 'p16',
    categoryId: 'c3',
    name: 'Headset Noise Cancelling',
    price: 'Rp 1.200.000',
    icon: Icons.headset,
  ),
  Product(
    id: 'p17',
    categoryId: 'c3',
    name: 'Smart Watch Model S',
    price: 'Rp 900.000',
    icon: Icons.watch,
  ),
  Product(
    id: 'p18',
    categoryId: 'c3',
    name: 'Power Bank 20000mAh',
    price: 'Rp 350.000',
    icon: Icons.battery_charging_full,
  ),
];