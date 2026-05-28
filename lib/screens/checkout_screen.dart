// lib/screens/checkout_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../providers/app_provider.dart';
import 'orders_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _payMethod = 0;
  final _methods = [
    {'icon': Icons.credit_card,           'label': 'Card'},
    {'icon': Icons.phone_android,         'label': 'e-Wallet'},
    {'icon': Icons.account_balance,       'label': 'Bank'},
    {'icon': Icons.local_shipping_outlined,'label': 'COD'},
  ];

  final _firstNameCtrl = TextEditingController(text: 'Asma');
  final _lastNameCtrl  = TextEditingController(text: 'Riyaz');
  final _addressCtrl   = TextEditingController(text: '45 Main Street');
  final _cityCtrl      = TextEditingController(text: 'Colombo');
  final _postalCtrl    = TextEditingController(text: '00300');
  final _phoneCtrl     = TextEditingController(text: '+94 77 123 4567');

  @override
  void dispose() {
    _firstNameCtrl.dispose(); _lastNameCtrl.dispose();
    _addressCtrl.dispose(); _cityCtrl.dispose();
    _postalCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    final cart   = context.read<CartProvider>();
    final auth   = context.read<AuthProvider>();
    final orders = context.read<OrdersProvider>();

    if (cart.items.isEmpty) return;

    final paymentLabels = ['Card', 'e-Wallet', 'Bank Transfer', 'Cash on Delivery'];

    final orderId = await orders.placeOrder(
      userId:          auth.userId,
      cartItems:       cart.items,
      total:           cart.total,
      deliveryName:    '${_firstNameCtrl.text} ${_lastNameCtrl.text}',
      deliveryAddress: _addressCtrl.text,
      deliveryCity:    _cityCtrl.text,
      phone:           _phoneCtrl.text,
      paymentMethod:   paymentLabels[_payMethod],
    );

    if (orderId != null && mounted) {
      cart.clear();
      _showSuccess(orderId);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to place order. Please try again.')));
    }
  }

  void _showSuccess(String orderId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(height: 8),
          Container(width: 70, height: 70,
            decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_outline, color: Color(0xFF2E7D32), size: 40)),
          const SizedBox(height: 16),
          Text('Order Placed!',
            style: GoogleFonts.playfairDisplay(
                color: AppColors.navy, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Order #${orderId.substring(0, 8).toUpperCase()}',
            style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
          const SizedBox(height: 6),
          Text('Your order has been placed successfully and is being processed.',
            style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
            textAlign: TextAlign.center),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.navy),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const OrdersScreen()));
              },
              child: Text('VIEW ORDERS',
                style: GoogleFonts.montserrat(
                    color: Colors.white, fontWeight: FontWeight.w700)))),
        ]),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final cart   = context.watch<CartProvider>();
    final orders = context.watch<OrdersProvider>();

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.white),
          onPressed: () => Navigator.pop(context)),
        title: Text('Checkout',
          style: GoogleFonts.montserrat(
              color: Colors.white, fontSize: 16,
              fontWeight: FontWeight.w600, letterSpacing: 1))),
      body: SingleChildScrollView(child: Column(children: [
        // Steps
        Container(color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            _step('1', 'Address', true),
            _stepLine(true),
            _step('2', 'Payment', true),
            _stepLine(false),
            _step('3', 'Review', false),
          ])),
        const SizedBox(height: 12),

        // Address section
        _section('📍 Delivery Address', Column(children: [
          _row([_field('First Name', _firstNameCtrl), _field('Last Name', _lastNameCtrl)]),
          const SizedBox(height: 12),
          _fullField('Address Line 1', _addressCtrl),
          const SizedBox(height: 12),
          _fullField('City', _cityCtrl),
          const SizedBox(height: 12),
          _row([_field('Postal Code', _postalCtrl)]),
          const SizedBox(height: 12),
          _fullField('Phone Number', _phoneCtrl),
        ])),
        const SizedBox(height: 12),

        // Payment section
        _section('💳 Payment Method', Column(children: [
          ...List.generate(_methods.length, (i) => GestureDetector(
            onTap: () => setState(() => _payMethod = i),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _payMethod == i
                    ? AppColors.navy.withOpacity(0.05) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: _payMethod == i ? AppColors.navy : const Color(0xFFEEEEEE),
                    width: _payMethod == i ? 2 : 1)),
              child: Row(children: [
                Icon(_methods[i]['icon'] as IconData,
                    color: _payMethod == i ? AppColors.navy : AppColors.gray),
                const SizedBox(width: 12),
                Text(_methods[i]['label'] as String,
                  style: GoogleFonts.montserrat(
                      color: _payMethod == i ? AppColors.navy : AppColors.gray,
                      fontWeight: _payMethod == i
                          ? FontWeight.w700 : FontWeight.w500)),
                const Spacer(),
                if (_payMethod == i)
                  const Icon(Icons.check_circle, color: AppColors.navy, size: 20),
              ]))),
        ])),
        const SizedBox(height: 12),

        // Order summary
        _section('🛍 Order Summary', Column(children: [
          ...cart.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(children: [
              ClipRRect(borderRadius: BorderRadius.circular(8),
                child: Image.network(item.product.imageUrl,
                  width: 56, height: 56, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                      width: 56, height: 56, color: AppColors.offWhite,
                      child: const Icon(Icons.image, color: AppColors.gray)))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(item.product.name,
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w600, fontSize: 13)),
                Text('${item.selectedSize} · ${item.selectedColor} · ×${item.quantity}',
                  style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 11)),
              ])),
              Text('LKR ${item.totalPrice.toStringAsFixed(0)}',
                style: GoogleFonts.montserrat(
                    color: AppColors.navy, fontWeight: FontWeight.w700)),
            ]))),
          const Divider(),
          _summaryRow('Subtotal', 'LKR ${cart.subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 6),
          _summaryRow('Delivery', 'LKR ${cart.delivery.toStringAsFixed(0)}'),
          const Divider(),
          _summaryRow('Total', 'LKR ${cart.total.toStringAsFixed(0)}', bold: true),
        ])),
        const SizedBox(height: 16),
      ])),

      // Place order button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16, offset: const Offset(0, -4))]),
        child: SizedBox(height: 54,
          child: ElevatedButton(
            onPressed: orders.loading ? null : _placeOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold, foregroundColor: AppColors.navy,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 4, shadowColor: AppColors.gold.withOpacity(0.4)),
            child: orders.loading
                ? const CircularProgressIndicator(strokeWidth: 2, color: AppColors.navy)
                : Text('PLACE ORDER · LKR ${cart.total.toStringAsFixed(0)}',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 1))))),
    );
  }

  Widget _step(String num, String label, bool done) => Column(children: [
    Container(width: 28, height: 28,
      decoration: BoxDecoration(
          color: done ? AppColors.gold : AppColors.offWhite,
          shape: BoxShape.circle,
          border: Border.all(color: done ? AppColors.gold : const Color(0xFFDDD))),
      child: Center(child: Text(num, style: GoogleFonts.montserrat(
          fontSize: 12, fontWeight: FontWeight.w700,
          color: done ? AppColors.navy : AppColors.gray)))),
    const SizedBox(height: 4),
    Text(label, style: GoogleFonts.montserrat(
        fontSize: 10, color: done ? AppColors.navy : AppColors.gray)),
  ]);

  Widget _stepLine(bool done) => Expanded(child: Container(
    height: 2, color: done ? AppColors.gold : const Color(0xFFDDD),
    margin: const EdgeInsets.only(bottom: 18)));

  Widget _section(String title, Widget content) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: GoogleFonts.montserrat(
          color: AppColors.navy, fontSize: 13, fontWeight: FontWeight.w700)),
      const SizedBox(height: 14),
      content,
    ]));

  Widget _row(List<Widget> children) => Row(
    children: children.expand((w) => [Expanded(child: w), const SizedBox(width: 10)]).toList()
        ..removeLast());

  Widget _field(String hint, TextEditingController ctrl) =>
    TextField(controller: ctrl,
      decoration: InputDecoration(
        hintText: hint, hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
        filled: true, fillColor: AppColors.offWhite,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), isDense: true),
      style: GoogleFonts.montserrat(fontSize: 13));

  Widget _fullField(String hint, TextEditingController ctrl) =>
    TextField(controller: ctrl,
      decoration: InputDecoration(
        hintText: hint, hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
        filled: true, fillColor: AppColors.offWhite,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), isDense: true),
      style: GoogleFonts.montserrat(fontSize: 13));

  Widget _summaryRow(String l, String v, {bool bold = false}) =>
    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(l, style: GoogleFonts.montserrat(
          color: AppColors.gray, fontSize: 13,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
      Text(v, style: GoogleFonts.montserrat(
          color: bold ? AppColors.navy : AppColors.gray,
          fontSize: bold ? 16 : 13,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
    ]);
}
