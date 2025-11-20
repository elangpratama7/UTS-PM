import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  // Menerima objek Category sebagai parameter
  final Category category;

  const ProductListScreen({
    super.key,
    required this.category,
  });

  // Widget untuk setiap item produk (Card) di Grid
  Widget _buildProductGridItem(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        // NAVIGATE TO ProductDetailScreen WITH productData
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => ProductDetailScreen(
              product: product,
            ),
          ),
        );
      },
      child: Card(
        // Menampilkan ikon, nama, dan harga produk
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              product.icon,
              size: 50,
              color: Colors.orange.shade700,
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              product.price,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filter produk berdasarkan categoryId
    final categoryProducts = DUMMY_PRODUCTS
        .where((prod) => prod.categoryId == category.id)
        .toList();

    return Scaffold(
      // TITLE: "[Nama Kategori]"
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Daftar Produk (${category.title})',
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              // Grid (2 kolom) berisi produk
              child: GridView.count(
                // Widget untuk membuat grid dengan jumlah kolom tetap
                crossAxisCount: 2, 
                crossAxisSpacing: 12.0, // Spasi horizontal
                mainAxisSpacing: 12.0, // Spasi vertikal
                childAspectRatio: 0.9, // Rasio aspek item grid
                children: categoryProducts.map((product) {
                  return _buildProductGridItem(context, product);
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}