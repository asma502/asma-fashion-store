// lib/models/order_model.dart
import 'product.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double total;
  final String status;
  final String deliveryName;
  final String deliveryAddress;
  final String deliveryCity;
  final String phone;
  final String paymentMethod;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.status,
    required this.deliveryName,
    required this.deliveryAddress,
    required this.deliveryCity,
    required this.phone,
    required this.paymentMethod,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id':              id,
    'userId':          userId,
    'items':           items.map((e) => e.toMap()).toList(),
    'total':           total,
    'status':          status,
    'deliveryName':    deliveryName,
    'deliveryAddress': deliveryAddress,
    'deliveryCity':    deliveryCity,
    'phone':           phone,
    'paymentMethod':   paymentMethod,
    'createdAt':       createdAt.toIso8601String(),
  };

  factory OrderModel.fromMap(Map<String, dynamic> m) => OrderModel(
    id:              m['id']              ?? '',
    userId:          m['userId']          ?? '',
    items:           (m['items'] as List<dynamic>? ?? [])
                         .map((e) => OrderItem.fromMap(Map<String, dynamic>.from(e)))
                         .toList(),
    total:           (m['total'] ?? 0).toDouble(),
    status:          m['status']          ?? 'Processing',
    deliveryName:    m['deliveryName']    ?? '',
    deliveryAddress: m['deliveryAddress'] ?? '',
    deliveryCity:    m['deliveryCity']    ?? '',
    phone:           m['phone']           ?? '',
    paymentMethod:   m['paymentMethod']   ?? 'COD',
    createdAt:       m['createdAt'] != null
        ? DateTime.tryParse(m['createdAt']) ?? DateTime.now()
        : DateTime.now(),
  );
}

class OrderItem {
  final String productId;
  final String productName;
  final String imageUrl;
  final double price;
  final int quantity;
  final String selectedSize;
  final String selectedColor;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.selectedSize,
    required this.selectedColor,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toMap() => {
    'productId':     productId,
    'productName':   productName,
    'imageUrl':      imageUrl,
    'price':         price,
    'quantity':      quantity,
    'selectedSize':  selectedSize,
    'selectedColor': selectedColor,
  };

  factory OrderItem.fromMap(Map<String, dynamic> m) => OrderItem(
    productId:     m['productId']     ?? '',
    productName:   m['productName']   ?? '',
    imageUrl:      m['imageUrl']      ?? '',
    price:         (m['price'] ?? 0).toDouble(),
    quantity:      m['quantity']      ?? 1,
    selectedSize:  m['selectedSize']  ?? '',
    selectedColor: m['selectedColor'] ?? '',
  );

  // Convert from CartItem
  static OrderItem fromCartItem(CartItem c) => OrderItem(
    productId:     c.product.id,
    productName:   c.product.name,
    imageUrl:      c.product.imageUrl,
    price:         c.product.price,
    quantity:      c.quantity,
    selectedSize:  c.selectedSize,
    selectedColor: c.selectedColor,
  );
}
