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
  final String price; 
  final IconData icon; 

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

const DUMMY_PRODUCTS = [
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
];