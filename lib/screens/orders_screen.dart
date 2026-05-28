// lib/screens/orders_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../providers/app_provider.dart';
import '../models/order_model.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth   = context.watch<AuthProvider>();
    final orders = context.watch<OrdersProvider>();

    // Start listening when we have a userId
    if (auth.userId.isNotEmpty) {
      context.read<OrdersProvider>().listenToOrders(auth.userId);
    }

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Column(children: [
        Container(
          color: AppColors.navy,
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 14),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios, color: AppColors.gold, size: 20)),
            const SizedBox(width: 12),
            Text('Order History',
              style: GoogleFonts.montserrat(
                  color: Colors.white, fontSize: 16,
                  fontWeight: FontWeight.w600, letterSpacing: 1)),
          ])),
        Expanded(child: orders.loading
            ? const Center(child: CircularProgressIndicator(color: AppColors.gold))
            : orders.orders.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: orders.orders.length,
                    itemBuilder: (_, i) => _orderCard(orders.orders[i]))),
      ]),
    );
  }

  Widget _emptyState() => Center(child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.shopping_bag_outlined, size: 80, color: AppColors.gray.withOpacity(0.4)),
      const SizedBox(height: 16),
      Text('No orders yet', style: GoogleFonts.playfairDisplay(
          color: AppColors.navy, fontSize: 20, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Start shopping to see your orders here',
          style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 13)),
    ]));

  Widget _orderCard(OrderModel o) {
    Color statusColor, statusBg;
    switch (o.status) {
      case 'Delivered': statusColor = const Color(0xFF2E7D32); statusBg = const Color(0xFFE8F5E9); break;
      case 'Shipped':   statusColor = const Color(0xFF1565C0); statusBg = const Color(0xFFE3F2FD); break;
      case 'Cancelled': statusColor = const Color(0xFFC62828); statusBg = const Color(0xFFFFEBEE); break;
      default:          statusColor = const Color(0xFFE65100); statusBg = const Color(0xFFFFF3E0);
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
            blurRadius: 12, offset: const Offset(0, 4))]),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('#${o.id.substring(0, 8).toUpperCase()}',
              style: GoogleFonts.montserrat(
                  color: AppColors.navy, fontSize: 13, fontWeight: FontWeight.w700)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(20)),
              child: Text(o.status, style: GoogleFonts.montserrat(
                  color: statusColor, fontSize: 11, fontWeight: FontWeight.w600))),
          ]),
          const SizedBox(height: 4),
          Text('${o.createdAt.day}/${o.createdAt.month}/${o.createdAt.year}',
            style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 11)),
          const Divider(height: 20),
          // Item images
          SizedBox(height: 54,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: o.items.length,
              itemBuilder: (_, i) => Container(
                width: 54, height: 54, margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFEEEEEE))),
                child: ClipRRect(borderRadius: BorderRadius.circular(8),
                  child: Image.network(o.items[i].imageUrl, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: AppColors.offWhite,
                        child: const Icon(Icons.image, color: AppColors.gray)))))),
          ),
          const SizedBox(height: 12),
          Text('${o.items.length} item${o.items.length > 1 ? 's' : ''}',
            style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total', style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 13)),
            Text('LKR ${o.total.toStringAsFixed(0)}',
              style: GoogleFonts.montserrat(
                  color: AppColors.navy, fontSize: 15, fontWeight: FontWeight.w700)),
          ]),
        ])));
  }
}
