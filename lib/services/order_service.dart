import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createOrder({
    required String userId,
    required List<CartItem> items,
    required String shippingAddress,
    String? notes,
  }) async {
    try {
      final totalAmount = items.fold<double>(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );

      final order = Order(
        id: '',
        userId: userId,
        items: items,
        totalAmount: totalAmount,
        status: 'Pending',
        shippingAddress: shippingAddress,
        notes: notes,
        createdAt: DateTime.now(),
      );

      final docRef = await _firestore.collection('orders').add(order.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create order: ${e.toString()}');
    }
  }

  Stream<List<Order>> getUserOrders(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Order.fromFirestore(doc)).toList());
  }

  Stream<List<Order>> getAllOrders() {
    return _firestore
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Order.fromFirestore(doc)).toList());
  }

  Future<Order?> getOrderById(String orderId) async {
    try {
      final doc = await _firestore.collection('orders').doc(orderId).get();
      if (doc.exists) {
        return Order.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get order: ${e.toString()}');
    }
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      final updates = <String, dynamic>{
        'status': newStatus,
      };

      if (newStatus == 'Delivered') {
        updates['deliveredAt'] = FieldValue.serverTimestamp();
      }

      await _firestore.collection('orders').doc(orderId).update(updates);
    } catch (e) {
      throw Exception('Failed to update order status: ${e.toString()}');
    }
  }

  Future<void> cancelOrder(String orderId) async {
    try {
      await updateOrderStatus(orderId, 'Cancelled');
    } catch (e) {
      throw Exception('Failed to cancel order: ${e.toString()}');
    }
  }

  Future<Map<String, int>> getOrderStatistics() async {
    try {
      final snapshot = await _firestore.collection('orders').get();
      final stats = <String, int>{
        'total': snapshot.docs.length,
        'pending': 0,
        'processing': 0,
        'shipped': 0,
        'delivered': 0,
        'cancelled': 0,
      };

      for (final doc in snapshot.docs) {
        final data = doc.data();
        final status = (data['status'] as String).toLowerCase();
        if (stats.containsKey(status)) {
          stats[status] = stats[status]! + 1;
        }
      }

      return stats;
    } catch (e) {
      throw Exception('Failed to get order statistics: ${e.toString()}');
    }
  }
}
