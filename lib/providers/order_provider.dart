import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../services/order_service.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();
  
  List<Order> _userOrders = [];
  List<Order> _allOrders = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Order> get userOrders => _userOrders;
  List<Order> get allOrders => _allOrders;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void subscribeToUserOrders(String userId) {
    _orderService.getUserOrders(userId).listen(
      (orders) {
        _userOrders = orders;
        notifyListeners();
      },
      onError: (error) {
        _setError(error.toString());
      },
    );
  }

  void subscribeToAllOrders() {
    _orderService.getAllOrders().listen(
      (orders) {
        _allOrders = orders;
        notifyListeners();
      },
      onError: (error) {
        _setError(error.toString());
      },
    );
  }

  Future<bool> createOrder({
    required String userId,
    required List<CartItem> items,
    required String shippingAddress,
    String? notes,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      await _orderService.createOrder(
        userId: userId,
        items: items,
        shippingAddress: shippingAddress,
        notes: notes,
      );

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<Order?> getOrderById(String orderId) async {
    try {
      return await _orderService.getOrderById(orderId);
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    try {
      _setLoading(true);
      _clearError();

      await _orderService.updateOrderStatus(orderId, newStatus);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    try {
      _setLoading(true);
      _clearError();

      await _orderService.cancelOrder(orderId);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<Map<String, int>> getOrderStatistics() async {
    try {
      return await _orderService.getOrderStatistics();
    } catch (e) {
      _setError(e.toString());
      return {};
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
