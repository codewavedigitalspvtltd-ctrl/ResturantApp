import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionRevenueService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String _pendingRevenue = 'pending';
  static const String _recognizedRevenue = 'recognized';
  static const String _cancelledRevenue = 'cancelled';

  static Future<void> upsertTransactionFromOrder(
    Map<String, dynamic> order,
  ) async {
    final orderId = (order['orderId'] ?? '').toString();
    final restaurantId = (order['restaurantId'] ?? '').toString();
    if (orderId.isEmpty || restaurantId.isEmpty) return;

    final restaurantName = (order['restaurantName'] ?? '').toString();
    final paymentId = (order['paymentId'] ?? '').toString();
    final paymentMethod = (order['paymentMethod'] ?? 'stripe').toString();
    final status = _normalizeOrderStatus(order['status'] ?? order['orderStatus']);
    final revenueStatus = _mapRevenueStatus(status);
    final amount = _toDouble(order['total']);
    final subtotal = _toDouble(order['subtotal']);
    final discount = _toDouble(order['discount']);
    final paymentStatus = paymentId.isEmpty ? 'unpaid' : 'paid';

    final transactionRef = _db.collection('k_transactions').doc(orderId);
    final walletRef = _db.collection('k_restaurant_revenue').doc(restaurantId);

    await _db.runTransaction((tx) async {
      final transactionSnap = await tx.get(transactionRef);
      final existing =
          transactionSnap.exists ? transactionSnap.data()! : <String, dynamic>{};

      final oldAmount = _toDouble(existing['amount']);
      final oldPaymentStatus = (existing['paymentStatus'] ?? '').toString();
      final oldRevenueStatus = (existing['revenueStatus'] ?? '').toString();
      final oldIsPaid = oldPaymentStatus == 'paid';
      final newIsPaid = paymentStatus == 'paid';

      final oldPending = _bucketAmount(oldAmount, oldRevenueStatus);
      final newPending = _bucketAmount(amount, revenueStatus);

      tx.set(
        transactionRef,
        {
          'transactionId': orderId,
          'orderId': orderId,
          'paymentId': paymentId,
          'paymentMethod': paymentMethod,
          'paymentStatus': paymentStatus,
          'orderStatus': status,
          'revenueStatus': revenueStatus,
          'amount': amount,
          'subtotal': subtotal,
          'discount': discount,
          'userId': (order['userId'] ?? '').toString(),
          'userName': (order['userName'] ?? '').toString(),
          'restaurantId': restaurantId,
          'restaurantName': restaurantName,
          'isDelivery': (order['isDelivery'] as bool?) ?? true,
          'fulfillmentType': (order['fulfillmentType'] ?? '').toString(),
          'createdAt': existing['createdAt'] ?? FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          if (revenueStatus == _recognizedRevenue)
            'recognizedAt': FieldValue.serverTimestamp(),
          if (revenueStatus == _cancelledRevenue)
            'cancelledAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      tx.set(
        walletRef,
        {
          'restaurantId': restaurantId,
          'restaurantName': restaurantName,
          'updatedAt': FieldValue.serverTimestamp(),
          'lastOrderId': orderId,
          'grossPaidRevenue':
              FieldValue.increment((newIsPaid ? amount : 0) - (oldIsPaid ? oldAmount : 0)),
          'paidOrders':
              FieldValue.increment((newIsPaid ? 1 : 0) - (oldIsPaid ? 1 : 0)),
          'pendingRevenue':
              FieldValue.increment(newPending.pending - oldPending.pending),
          'recognizedRevenue': FieldValue.increment(
            newPending.recognized - oldPending.recognized,
          ),
          'cancelledRevenue': FieldValue.increment(
            newPending.cancelled - oldPending.cancelled,
          ),
          'pendingOrders':
              FieldValue.increment(newPending.pendingCount - oldPending.pendingCount),
          'recognizedOrders': FieldValue.increment(
            newPending.recognizedCount - oldPending.recognizedCount,
          ),
          'cancelledOrders': FieldValue.increment(
            newPending.cancelledCount - oldPending.cancelledCount,
          ),
        },
        SetOptions(merge: true),
      );
    });
  }

  static String _mapRevenueStatus(String orderStatus) {
    final normalized = _normalizeOrderStatus(orderStatus);
    if (normalized == 'delivered') return _recognizedRevenue;
    if (normalized == 'cancelled') return _cancelledRevenue;
    return _pendingRevenue;
  }

  static String _normalizeOrderStatus(dynamic rawStatus) {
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

  static _RevenueBucket _bucketAmount(double amount, String revenueStatus) {
    if (revenueStatus == _recognizedRevenue) {
      return _RevenueBucket(
        recognized: amount,
        recognizedCount: 1,
      );
    }
    if (revenueStatus == _cancelledRevenue) {
      return _RevenueBucket(
        cancelled: amount,
        cancelledCount: 1,
      );
    }
    return _RevenueBucket(
      pending: amount,
      pendingCount: 1,
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class _RevenueBucket {
  final double pending;
  final double recognized;
  final double cancelled;
  final int pendingCount;
  final int recognizedCount;
  final int cancelledCount;

  const _RevenueBucket({
    this.pending = 0,
    this.recognized = 0,
    this.cancelled = 0,
    this.pendingCount = 0,
    this.recognizedCount = 0,
    this.cancelledCount = 0,
  });
}
