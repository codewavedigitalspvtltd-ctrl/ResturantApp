import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/services/transaction_revenue.dart';

class OrderFlowService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static String normalizedStatus(dynamic rawStatus) {
    final status = (rawStatus ?? '').toString().trim();
    switch (status) {
      case 'orderStatus':
        return 'pending';
      case 'on_the_way':
        return 'onTheWay';
      default:
        return status.isEmpty ? 'pending' : status;
    }
  }

  static bool isTerminalStatus(String status) {
    final normalized = normalizedStatus(status);
    return normalized == 'delivered' || normalized == 'cancelled';
  }

  static bool isOngoing(String status) => !isTerminalStatus(status);

  static bool isDeliveryFromFields(
    dynamic isDelivery,
    dynamic fulfillmentType,
  ) {
    if (isDelivery is bool) return isDelivery;

    final type = (fulfillmentType ?? '').toString().trim().toLowerCase();
    if (type == 'pickup') return false;
    if (type == 'delivery') return true;
    return true;
  }

  static bool resolveIsDelivery(Map<String, dynamic> order) {
    return isDeliveryFromFields(order['isDelivery'], order['fulfillmentType']);
  }

  static String fulfillmentLabel(bool isDelivery) =>
      isDelivery ? 'Delivery' : 'Pickup';

  static String paymentLabel(String method) {
    final value = method.toLowerCase();
    if (value.contains('cash')) return 'Cash';
    if (value.contains('stripe')) return 'Stripe / Apple Pay';
    if (value.contains('apple')) return 'Apple Pay';
    if (value.contains('card')) return 'Card';
    return method.isEmpty ? 'Stripe / Apple Pay' : method;
  }

  static String statusLabel(String status, {required bool isDelivery}) {
    switch (normalizedStatus(status)) {
      case 'pending':
        return 'Pending';
      case 'accepted':
        return 'Accepted';
      case 'ready':
        return isDelivery ? 'Ready for delivery' : 'Ready for pickup';
      case 'onTheWay':
        return 'On the way';
      case 'delivered':
        return isDelivery ? 'Delivered' : 'Picked up';
      case 'cancelled':
        return 'Cancelled';
      default:
        return 'Pending';
    }
  }

  static Color statusColor(String status) {
    switch (normalizedStatus(status)) {
      case 'accepted':
        return const Color(0xff127A5E);
      case 'ready':
        return const Color(0xffB36618);
      case 'onTheWay':
        return const Color(0xff1363DF);
      case 'delivered':
        return const Color(0xff127A5E);
      case 'cancelled':
        return const Color(0xffD32F2F);
      default:
        return const Color(0xffFF9228);
    }
  }

  static String primaryActionLabel(String status, {required bool isDelivery}) {
    switch (normalizedStatus(status)) {
      case 'pending':
        return 'Accept Order';
      case 'accepted':
        return isDelivery ? 'Mark Ready' : 'Mark Ready for Pickup';
      case 'ready':
        return isDelivery ? 'Mark Out for Delivery' : 'Mark Picked Up';
      case 'onTheWay':
        return 'Mark Delivered';
      case 'delivered':
        return isDelivery ? 'Order Delivered' : 'Order Picked Up';
      case 'cancelled':
        return 'Order Cancelled';
      default:
        return 'Accept Order';
    }
  }

  static String? nextPrimaryStatus(String status, {required bool isDelivery}) {
    switch (normalizedStatus(status)) {
      case 'pending':
        return 'accepted';
      case 'accepted':
        return 'ready';
      case 'ready':
        return isDelivery ? 'onTheWay' : 'delivered';
      case 'onTheWay':
        return 'delivered';
      default:
        return null;
    }
  }

  static String timeAgo(dynamic rawCreatedAt) {
    DateTime? date;
    if (rawCreatedAt is Timestamp) {
      date = rawCreatedAt.toDate();
    } else if (rawCreatedAt is DateTime) {
      date = rawCreatedAt;
    }

    if (date == null) return 'Just now';

    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hrs ago';
    return '${diff.inDays} days ago';
  }

  static Future<void> createNotification({
    required String recipientUserId,
    required String title,
    required String body,
    String type = 'general',
    String? orderId,
    String? restaurantId,
    String? reviewId,
  }) async {
    if (recipientUserId.isEmpty) return;

    final doc = _db.collection('notifications').doc();
    await doc.set({
      'id': doc.id,
      'recipientUserId': recipientUserId,
      'title': title,
      'body': body,
      'type': type,
      'orderId': orderId,
      'restaurantId': restaurantId,
      'reviewId': reviewId,
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> markNotificationAsRead(String notificationId) async {
    await _db.collection('notifications').doc(notificationId).set({
      'isRead': true,
      'readAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<void> markAllNotificationsAsRead(String userId) async {
    if (userId.isEmpty) return;

    final snapshot = await _db
        .collection('notifications')
        .where('recipientUserId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .get();

    if (snapshot.docs.isEmpty) return;

    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.set(
        doc.reference,
        {
          'isRead': true,
          'readAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    }
    await batch.commit();
  }

  static Future<void> createOrderNotifications(Map<String, dynamic> order) async {
    final customerName = (order['userName'] ?? 'Customer').toString();
    final restaurantName = (order['restaurantName'] ?? 'Restaurant').toString();
    final orderId = (order['orderId'] ?? '').toString();

    await Future.wait([
      createNotification(
        recipientUserId: (order['userId'] ?? '').toString(),
        title: 'Order placed',
        body: 'Your order #$orderId was sent to $restaurantName.',
        type: 'order_created',
        orderId: orderId,
        restaurantId: (order['restaurantId'] ?? '').toString(),
      ),
      createNotification(
        recipientUserId: (order['restaurantId'] ?? '').toString(),
        title: 'New order received',
        body: '$customerName placed order #$orderId.',
        type: 'order_created',
        orderId: orderId,
        restaurantId: (order['restaurantId'] ?? '').toString(),
      ),
    ]);
  }

  static Future<void> updateOrderStatus({
    required String orderId,
    required String newStatus,
  }) async {
    final ref = _db.collection('k_orders').doc(orderId);
    final snapshot = await ref.get();
    if (!snapshot.exists) return;

    final order = snapshot.data() ?? <String, dynamic>{};
    await ref.set({
      'status': newStatus,
      'orderStatus': newStatus,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    final updatedOrder = Map<String, dynamic>.from(order)
      ..['status'] = newStatus
      ..['orderStatus'] = newStatus;
    await TransactionRevenueService.upsertTransactionFromOrder(updatedOrder);

    final isDelivery = (order['isDelivery'] as bool?) ?? true;
    final statusText = statusLabel(newStatus, isDelivery: isDelivery);
    await createNotification(
      recipientUserId: (order['userId'] ?? '').toString(),
      title: 'Order update',
      body: 'Your order #$orderId is now $statusText.',
      type: 'order_status',
      orderId: orderId,
      restaurantId: (order['restaurantId'] ?? '').toString(),
    );
  }
}
