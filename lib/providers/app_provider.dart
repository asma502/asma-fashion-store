// lib/providers/app_provider.dart
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/user_model.dart';
import '../models/order_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

// ══════════════════════════════════════════════════════════════
// AUTH PROVIDER
// ══════════════════════════════════════════════════════════════
class AuthProvider extends ChangeNotifier {
  final _authService = AuthService();

  UserModel? _user;
  bool _loading = false;
  String _error = '';
  bool _isLoggedIn = false;

  UserModel? get user      => _user;
  bool   get isLoggedIn    => _isLoggedIn;
  bool   get loading       => _loading;
  String get error         => _error;
  String get userId        => _user?.uid ?? '';

  AuthProvider() {
    // Listen for Firebase auth state changes
    _authService.userStream.listen((firebaseUser) async {
      if (firebaseUser != null) {
        _user = await _authService.getUserProfile(firebaseUser.uid);
        _isLoggedIn = true;
      } else {
        _user = null;
        _isLoggedIn = false;
      }
      notifyListeners();
    });
  }

  Future<bool> login(String email, String password) async {
    _loading = true; _error = ''; notifyListeners();
    try {
      _user = await _authService.login(email: email, password: password);
      _isLoggedIn = true;
      _loading = false; notifyListeners(); return true;
    } catch (e) {
      _error = e.toString();
      _loading = false; notifyListeners(); return false;
    }
  }

  Future<bool> register(String name, String email,
      String password, String phone) async {
    _loading = true; _error = ''; notifyListeners();
    try {
      _user = await _authService.register(
          name: name, email: email, password: password, phone: phone);
      _isLoggedIn = true;
      _loading = false; notifyListeners(); return true;
    } catch (e) {
      _error = e.toString();
      _loading = false; notifyListeners(); return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null; _isLoggedIn = false; notifyListeners();
  }

  Future<bool> updateProfile(UserModel updated) async {
    try {
      await _authService.updateProfile(updated);
      _user = updated; notifyListeners(); return true;
    } catch (_) { return false; }
  }

  Future<bool> resetPassword(String email) async {
    try {
      await _authService.resetPassword(email); return true;
    } catch (e) {
      _error = e.toString(); notifyListeners(); return false;
    }
  }

  void clearError() { _error = ''; notifyListeners(); }
}

// ══════════════════════════════════════════════════════════════
// CART PROVIDER
// ══════════════════════════════════════════════════════════════
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items    => _items;
  int    get count            => _items.fold(0, (s, i) => s + i.quantity);
  double get subtotal         => _items.fold(0, (s, i) => s + i.totalPrice);
  double get delivery         => _items.isEmpty ? 0 : 350;
  double get total            => subtotal + delivery;

  void addItem(Product product, String size, String color) {
    final idx = _items.indexWhere((i) =>
        i.product.id == product.id &&
        i.selectedSize == size &&
        i.selectedColor == color);
    if (idx >= 0) {
      _items[idx].quantity++;
    } else {
      _items.add(CartItem(
          product: product, selectedSize: size, selectedColor: color));
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index); notifyListeners();
  }

  void updateQty(int index, int delta) {
    _items[index].quantity += delta;
    if (_items[index].quantity <= 0) _items.removeAt(index);
    notifyListeners();
  }

  void clear() { _items.clear(); notifyListeners(); }
}

// ══════════════════════════════════════════════════════════════
// WISHLIST PROVIDER
// ══════════════════════════════════════════════════════════════
class WishlistProvider extends ChangeNotifier {
  final _firestoreService = FirestoreService();
  final List<Product> _items = [];
  final Set<String> _ids = {};

  List<Product> get items => _items;
  bool has(String id) => _ids.contains(id);

  // Load wishlist from Firestore
  void listenToWishlist(String userId, List<Product> allProducts) {
    _firestoreService.wishlistStream(userId).listen((ids) {
      _ids.clear();
      _items.clear();
      _ids.addAll(ids);
      for (final id in ids) {
        final product = allProducts.firstWhere(
            (p) => p.id == id, orElse: () => allProducts.first);
        if (!_items.any((p) => p.id == id)) _items.add(product);
      }
      notifyListeners();
    });
  }

  Future<void> toggle(String userId, Product product) async {
    final isWishlisted = has(product.id);
    await _firestoreService.toggleWishlist(userId, product.id, isWishlisted);
    if (isWishlisted) {
      _ids.remove(product.id);
      _items.removeWhere((p) => p.id == product.id);
    } else {
      _ids.add(product.id);
      _items.add(product);
    }
    notifyListeners();
  }
}

// ══════════════════════════════════════════════════════════════
// PRODUCTS PROVIDER
// ══════════════════════════════════════════════════════════════
class ProductsProvider extends ChangeNotifier {
  final _firestoreService = FirestoreService();
  List<Product> _all = [];
  List<Product> _filtered = [];
  String _selectedCategory = 'All';
  bool _loading = true;

  List<Product> get all              => _all;
  List<Product> get filtered         => _filtered;
  List<Product> get featured         => _all.where((p) => p.isFeatured).toList();
  List<Product> get newArrivals      => _all.where((p) => p.isNew).toList();
  String get selectedCategory        => _selectedCategory;
  bool   get loading                 => _loading;

  void init() {
    _firestoreService.productsStream().listen((products) {
      _all = products;
      _applyFilter();
      _loading = false;
      notifyListeners();
    });
  }

  void setCategory(String cat) {
    _selectedCategory = cat; _applyFilter(); notifyListeners();
  }

  void search(String query) {
    if (query.isEmpty) { _applyFilter(); return; }
    final q = query.toLowerCase();
    _filtered = _all.where((p) =>
        p.name.toLowerCase().contains(q) ||
        p.brand.toLowerCase().contains(q) ||
        p.category.toLowerCase().contains(q)).toList();
    notifyListeners();
  }

  void _applyFilter() {
    _filtered = _selectedCategory == 'All'
        ? _all
        : _all.where((p) => p.category == _selectedCategory).toList();
  }
}

// ══════════════════════════════════════════════════════════════
// ORDERS PROVIDER
// ══════════════════════════════════════════════════════════════
class OrdersProvider extends ChangeNotifier {
  final _firestoreService = FirestoreService();
  List<OrderModel> _orders = [];
  bool _loading = false;

  List<OrderModel> get orders => _orders;
  bool             get loading => _loading;

  void listenToOrders(String userId) {
    _firestoreService.ordersStream(userId).listen((orders) {
      _orders = orders; notifyListeners();
    });
  }

  Future<String?> placeOrder({
    required String userId,
    required List<CartItem> cartItems,
    required double total,
    required String deliveryName,
    required String deliveryAddress,
    required String deliveryCity,
    required String phone,
    required String paymentMethod,
  }) async {
    _loading = true; notifyListeners();
    try {
      final order = OrderModel(
        id:              '',
        userId:          userId,
        items:           cartItems.map(OrderItem.fromCartItem).toList(),
        total:           total,
        status:          'Processing',
        deliveryName:    deliveryName,
        deliveryAddress: deliveryAddress,
        deliveryCity:    deliveryCity,
        phone:           phone,
        paymentMethod:   paymentMethod,
        createdAt:       DateTime.now(),
      );
      final id = await _firestoreService.placeOrder(order);
      _loading = false; notifyListeners();
      return id;
    } catch (e) {
      _loading = false; notifyListeners(); return null;
    }
  }
}
