// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';
import '../models/order_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  // ════════════════════════════════════════════════════════
  // PRODUCTS
  // ════════════════════════════════════════════════════════

  /// Fetch all products from Firestore
  Stream<List<Product>> productsStream() => _db
      .collection('products')
      .snapshots()
      .map((snap) => snap.docs
          .map((d) => _productFromDoc(d))
          .toList());

  /// Fetch featured products
  Stream<List<Product>> featuredProductsStream() => _db
      .collection('products')
      .where('isFeatured', isEqualTo: true)
      .snapshots()
      .map((snap) => snap.docs.map(_productFromDoc).toList());

  /// Fetch products by category
  Stream<List<Product>> productsByCategory(String category) {
    if (category == 'All') return productsStream();
    return _db
        .collection('products')
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snap) => snap.docs.map(_productFromDoc).toList());
  }

  /// Search products by name
  Future<List<Product>> searchProducts(String query) async {
    final snap = await _db.collection('products').get();
    final q = query.toLowerCase();
    return snap.docs
        .map(_productFromDoc)
        .where((p) =>
            p.name.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q))
        .toList();
  }

  /// Seed initial products into Firestore (run once)
  Future<void> seedProducts() async {
    final existing = await _db.collection('products').limit(1).get();
    if (existing.docs.isNotEmpty) return; // Already seeded

    final batch = _db.batch();
    for (final p in SampleData.products) {
      final ref = _db.collection('products').doc(p.id);
      batch.set(ref, {
        'id':            p.id,
        'name':          p.name,
        'brand':         p.brand,
        'category':      p.category,
        'price':         p.price,
        'originalPrice': p.originalPrice,
        'imageUrl':      p.imageUrl,
        'description':   p.description,
        'sizes':         p.sizes,
        'colors':        p.colors,
        'rating':        p.rating,
        'reviewCount':   p.reviewCount,
        'isNew':         p.isNew,
        'isFeatured':    p.isFeatured,
      });
    }
    await batch.commit();
  }

  Product _productFromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return Product(
      id:           d['id']            ?? doc.id,
      name:         d['name']          ?? '',
      brand:        d['brand']         ?? '',
      category:     d['category']      ?? '',
      price:        (d['price'] ?? 0).toDouble(),
      originalPrice: d['originalPrice'] != null
          ? (d['originalPrice']).toDouble() : null,
      imageUrl:     d['imageUrl']      ?? '',
      description:  d['description']   ?? '',
      sizes:        List<String>.from(d['sizes']  ?? []),
      colors:       List<String>.from(d['colors'] ?? []),
      rating:       (d['rating'] ?? 0).toDouble(),
      reviewCount:  d['reviewCount']   ?? 0,
      isNew:        d['isNew']         ?? false,
      isFeatured:   d['isFeatured']    ?? false,
    );
  }

  // ════════════════════════════════════════════════════════
  // WISHLIST
  // ════════════════════════════════════════════════════════

  /// Stream wishlist product IDs for a user
  Stream<List<String>> wishlistStream(String userId) => _db
      .collection('users')
      .doc(userId)
      .collection('wishlist')
      .snapshots()
      .map((snap) => snap.docs.map((d) => d.id).toList());

  /// Add product to wishlist
  Future<void> addToWishlist(String userId, String productId) => _db
      .collection('users')
      .doc(userId)
      .collection('wishlist')
      .doc(productId)
      .set({'addedAt': FieldValue.serverTimestamp()});

  /// Remove product from wishlist
  Future<void> removeFromWishlist(String userId, String productId) => _db
      .collection('users')
      .doc(userId)
      .collection('wishlist')
      .doc(productId)
      .delete();

  /// Toggle wishlist
  Future<void> toggleWishlist(String userId, String productId, bool isWishlisted) {
    if (isWishlisted) return removeFromWishlist(userId, productId);
    return addToWishlist(userId, productId);
  }

  // ════════════════════════════════════════════════════════
  // ORDERS
  // ════════════════════════════════════════════════════════

  /// Place a new order
  Future<String> placeOrder(OrderModel order) async {
    final ref = _db.collection('orders').doc();
    final updated = OrderModel(
      id:              ref.id,
      userId:          order.userId,
      items:           order.items,
      total:           order.total,
      status:          'Processing',
      deliveryName:    order.deliveryName,
      deliveryAddress: order.deliveryAddress,
      deliveryCity:    order.deliveryCity,
      phone:           order.phone,
      paymentMethod:   order.paymentMethod,
      createdAt:       DateTime.now(),
    );
    await ref.set(updated.toMap());
    return ref.id;
  }

  /// Stream all orders for a user
  Stream<List<OrderModel>> ordersStream(String userId) => _db
      .collection('orders')
      .where('userId', isEqualTo: userId)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((snap) => snap.docs
          .map((d) => OrderModel.fromMap(d.data()))
          .toList());

  // ════════════════════════════════════════════════════════
  // USER PROFILE
  // ════════════════════════════════════════════════════════

  Future<void> updateUserProfile(UserModel user) => _db
      .collection('users')
      .doc(user.uid)
      .update(user.toMap());

  Stream<UserModel?> userProfileStream(String uid) => _db
      .collection('users')
      .doc(uid)
      .snapshots()
      .map((doc) => doc.exists && doc.data() != null
          ? UserModel.fromMap(doc.data()!)
          : null);
}
