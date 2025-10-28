import 'package:flutter/foundation.dart';
import 'dart:io';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String? _selectedCategory;
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _filteredProducts.isEmpty && _selectedCategory == null
      ? _products
      : _filteredProducts;
  String? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<String> get categories => _products
      .map((p) => p.category)
      .toSet()
      .toList()
    ..sort();

  void subscribeToProducts() {
    _productService.getProducts().listen(
      (productList) {
        _products = productList;
        if (_selectedCategory != null) {
          _filteredProducts = _products
              .where((p) => p.category == _selectedCategory)
              .toList();
        }
        notifyListeners();
      },
      onError: (error) {
        _setError(error.toString());
      },
    );
  }

  void filterByCategory(String? category) {
    _selectedCategory = category;
    if (category == null) {
      _filteredProducts = [];
    } else {
      _filteredProducts = _products.where((p) => p.category == category).toList();
    }
    notifyListeners();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = [];
    } else {
      _filteredProducts = _products
          .where((p) =>
              p.name.toLowerCase().contains(query.toLowerCase()) ||
              p.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<Product?> getProductById(String productId) async {
    try {
      return await _productService.getProductById(productId);
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<bool> addProduct({
    required String name,
    required String description,
    required double price,
    required String category,
    required int stock,
    List<File>? imageFiles,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      final imageUrls = <String>[];
      
      final tempProduct = Product(
        id: 'temp',
        name: name,
        description: description,
        price: price,
        category: category,
        imageUrls: imageUrls,
        stock: stock,
        isAvailable: stock > 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final productId = await _productService.addProduct(tempProduct);

      if (imageFiles != null && imageFiles.isNotEmpty) {
        for (final imageFile in imageFiles) {
          final imageUrl = await _productService.uploadProductImage(imageFile, productId);
          imageUrls.add(imageUrl);
        }

        final product = tempProduct.copyWith(id: productId, imageUrls: imageUrls);
        await _productService.updateProduct(product);
      }

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateProduct(Product product) async {
    try {
      _setLoading(true);
      _clearError();

      await _productService.updateProduct(product);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteProduct(String productId) async {
    try {
      _setLoading(true);
      _clearError();

      await _productService.deleteProduct(productId);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}
