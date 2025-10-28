import 'product_model.dart';

class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      product: Product(
        id: map['productId'] ?? '',
        name: map['productName'] ?? '',
        description: map['productDescription'] ?? '',
        price: (map['productPrice'] ?? 0.0).toDouble(),
        category: map['productCategory'] ?? 'Other',
        imageUrls: List<String>.from(map['productImageUrls'] ?? []),
        stock: map['productStock'] ?? 0,
        isAvailable: map['productIsAvailable'] ?? true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      quantity: map['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': product.id,
      'productName': product.name,
      'productDescription': product.description,
      'productPrice': product.price,
      'productCategory': product.category,
      'productImageUrls': product.imageUrls,
      'productStock': product.stock,
      'productIsAvailable': product.isAvailable,
      'quantity': quantity,
    };
  }

  double get totalPrice => product.price * quantity;

  CartItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
