import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_loader.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/constants.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.push('/cart'),
          ),
        ],
      ),
      body: FutureBuilder<Product?>(
        future: context.read<ProductProvider>().getProductById(widget.productId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const AppCircularLoader();
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Product not found'));
          }

          final product = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageGallery(product),
                Padding(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Chip(
                            label: Text(product.category),
                            backgroundColor: AppConstants.accentPurple.withValues(alpha: 0.3),
                          ),
                          const Spacer(),
                          if (product.stock <= 5 && product.stock > 0)
                            Chip(
                              label: Text('Only ${product.stock} left'),
                              backgroundColor: Colors.orange.shade100,
                            ),
                          if (product.stock == 0)
                            Chip(
                              label: const Text('Out of Stock'),
                              backgroundColor: Colors.red.shade100,
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        product.name,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppConstants.formatCurrency(product.price),
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              color: AppConstants.primaryGreen,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Description',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey.shade700,
                              height: 1.5,
                            ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomSheet: FutureBuilder<Product?>(
        future: context.read<ProductProvider>().getProductById(widget.productId),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data == null) {
            return const SizedBox.shrink();
          }

          final product = snapshot.data!;

          return Container(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: AppButton(
                text: 'Add to Cart',
                icon: Icons.shopping_cart,
                onPressed: product.stock > 0
                    ? () {
                        context.read<CartProvider>().addToCart(product);
                        showSuccessSnackbar(context, 'Added to cart!');
                      }
                    : () {
                        showErrorSnackbar(context, 'Product out of stock');
                      },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageGallery(Product product) {
    final images = product.imageUrls.isNotEmpty
        ? product.imageUrls
        : [AppConstants.defaultProductImage];

    return Column(
      children: [
        SizedBox(
          height: 400,
          child: CachedNetworkImage(
            imageUrl: images[_selectedImageIndex],
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => const AppCircularLoader(),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey.shade200,
              child: const Icon(Icons.image_not_supported, size: 100),
            ),
          ),
        ),
        if (images.length > 1)
          Container(
            height: 80,
            margin: const EdgeInsets.symmetric(vertical: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedImageIndex = index;
                    });
                  },
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _selectedImageIndex == index
                            ? AppConstants.primaryGreen
                            : Colors.grey.shade300,
                        width: _selectedImageIndex == index ? 3 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: images[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
