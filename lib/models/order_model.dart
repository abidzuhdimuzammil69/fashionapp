import 'package:flutter/material.dart';
// Hapus import product_model.dart karena tidak digunakan

enum OrderStatus {
  pending('Menunggu Konfirmasi'),
  processing('Diproses'),
  shipped('Dikirim'),
  delivered('Selesai'),
  cancelled('Dibatalkan');

  final String label;
  const OrderStatus(this.label);

  static OrderStatus fromString(String value) {
    return OrderStatus.values.firstWhere(
      (e) => e.toString() == value,
      orElse: () => OrderStatus.pending,
    );
  }
}

enum PaymentMethod {
  cod('COD'),
  transfer('Transfer Bank');

  final String label;
  const PaymentMethod(this.label);

  static PaymentMethod fromString(String value) {
    return PaymentMethod.values.firstWhere(
      (e) => e.toString() == value,
      orElse: () => PaymentMethod.cod,
    );
  }
}

enum PaymentStatus {
  pending('Menunggu Pembayaran'),
  paid('Dibayar'),
  failed('Gagal'),
  refunded('Dikembalikan');

  final String label;
  const PaymentStatus(this.label);

  static PaymentStatus fromString(String value) {
    return PaymentStatus.values.firstWhere(
      (e) => e.toString() == value,
      orElse: () => PaymentStatus.pending,
    );
  }
}

class OrderItem {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;
  final String size;
  final double? promoPrice;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    required this.size,
    this.promoPrice,
  });

  double get subtotal => (promoPrice ?? price) * quantity;
  double get discount => (price - (promoPrice ?? price)) * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      productImage: json['productImage'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      size: json['size'] ?? '',
      promoPrice: json['promoPrice']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
      'size': size,
      'promoPrice': promoPrice,
    };
  }
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final String address;
  final String? notes;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final OrderStatus status;
  final double shippingCost;
  final double? discountAmount;
  final String? paymentProof;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? shippedAt;
  final DateTime? deliveredAt;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.address,
    this.notes,
    required this.paymentMethod,
    this.paymentStatus = PaymentStatus.pending,
    this.status = OrderStatus.pending,
    this.shippingCost = 15000,
    this.discountAmount,
    this.paymentProof,
    required this.createdAt,
    this.updatedAt,
    this.shippedAt,
    this.deliveredAt,
  });

  double get subtotal {
    return items.fold(0, (sum, item) => sum + item.subtotal);
  }

  double get total {
    double total = subtotal + shippingCost;
    if (discountAmount != null) {
      total -= discountAmount!;
    }
    return total;
  }

  double get totalDiscount {
    return items.fold(0, (sum, item) => sum + item.discount);
  }

  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      items: (json['items'] as List?)
          ?.map((e) => OrderItem.fromJson(e))
          .toList() ?? [],
      address: json['address'] ?? '',
      notes: json['notes'],
      paymentMethod: PaymentMethod.fromString(json['paymentMethod'] ?? 'COD'),
      paymentStatus: PaymentStatus.fromString(json['paymentStatus'] ?? 'pending'),
      status: OrderStatus.fromString(json['status'] ?? 'pending'),
      shippingCost: (json['shippingCost'] ?? 15000).toDouble(),
      discountAmount: json['discountAmount']?.toDouble(),
      paymentProof: json['paymentProof'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : null,
      shippedAt: json['shippedAt'] != null 
          ? DateTime.parse(json['shippedAt']) 
          : null,
      deliveredAt: json['deliveredAt'] != null 
          ? DateTime.parse(json['deliveredAt']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((e) => e.toJson()).toList(),
      'address': address,
      'notes': notes,
      'paymentMethod': paymentMethod.toString(),
      'paymentStatus': paymentStatus.toString(),
      'status': status.toString(),
      'shippingCost': shippingCost,
      'discountAmount': discountAmount,
      'paymentProof': paymentProof,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'shippedAt': shippedAt?.toIso8601String(),
      'deliveredAt': deliveredAt?.toIso8601String(),
    };
  }

  Order copyWith({
    String? id,
    String? userId,
    List<OrderItem>? items,
    String? address,
    String? notes,
    PaymentMethod? paymentMethod,
    PaymentStatus? paymentStatus,
    OrderStatus? status,
    double? shippingCost,
    double? discountAmount,
    String? paymentProof,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? shippedAt,
    DateTime? deliveredAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      status: status ?? this.status,
      shippingCost: shippingCost ?? this.shippingCost,
      discountAmount: discountAmount ?? this.discountAmount,
      paymentProof: paymentProof ?? this.paymentProof,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shippedAt: shippedAt ?? this.shippedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }

  String getStatusIcon() {
    switch (status) {
      case OrderStatus.pending:
        return '⏳';
      case OrderStatus.processing:
        return '🔄';
      case OrderStatus.shipped:
        return '🚚';
      case OrderStatus.delivered:
        return '✅';
      case OrderStatus.cancelled:
        return '❌';
    }
  }

  Color getStatusColor() {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.processing:
        return Colors.blue;
      case OrderStatus.shipped:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  bool get canCancel {
    return status == OrderStatus.pending || status == OrderStatus.processing;
  }

  bool get canReview {
    return status == OrderStatus.delivered;
  }
}

class OrderHistory {
  final List<Order> orders;
  final int totalOrders;
  final int totalItems;
  final double totalSpent;

  OrderHistory({
    required this.orders,
    required this.totalOrders,
    required this.totalItems,
    required this.totalSpent,
  });

  factory OrderHistory.fromJson(Map<String, dynamic> json) {
    final ordersList = (json['orders'] as List?)
        ?.map((e) => Order.fromJson(e))
        .toList() ?? [];
    
    return OrderHistory(
      orders: ordersList,
      totalOrders: json['totalOrders'] ?? ordersList.length,
      totalItems: json['totalItems'] ?? ordersList.fold(0, (sum, order) => sum + order.totalItems),
      totalSpent: json['totalSpent'] ?? ordersList.fold(0.0, (sum, order) => sum + order.total),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orders': orders.map((e) => e.toJson()).toList(),
      'totalOrders': totalOrders,
      'totalItems': totalItems,
      'totalSpent': totalSpent,
    };
  }
}