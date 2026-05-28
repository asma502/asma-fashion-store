import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<CartItem> _items = [
    CartItem(product: SampleData.products[0], selectedSize: 'M', selectedColor: 'Coral', quantity: 1),
    CartItem(product: SampleData.products[2], selectedSize: '32', selectedColor: 'Navy', quantity: 2),
    CartItem(product: SampleData.products[3], selectedSize: 'One Size', selectedColor: 'Tan', quantity: 1),
  ];

  double get subtotal => _items.fold(0, (sum, i) => sum + i.totalPrice);
  double get delivery => 350;
  double get discount => 2000;
  double get total => subtotal + delivery - discount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        title: Text('My Cart (${_items.length})', style: GoogleFonts.montserrat(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 1)),
        leading: Navigator.canPop(context)
            ? IconButton(icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18), onPressed: () => Navigator.pop(context))
            : null,
        actions: [
          if (_items.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _items.clear()),
              child: Text('Clear', style: GoogleFonts.montserrat(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
        ],
      ),
      body: _items.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.shopping_bag_outlined, size: 72, color: AppColors.grayLight),
                const SizedBox(height: 16),
                Text('Your cart is empty', style: GoogleFonts.playfairDisplay(color: AppColors.gray, fontSize: 20)),
                const SizedBox(height: 8),
                Text('Add items to get started', style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 13)),
              ]),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 14),
                  ..._items.map((item) => _CartItemCard(
                    item: item,
                    onRemove: () => setState(() => _items.remove(item)),
                    onQtyChange: (delta) => setState(() {
                      item.quantity += delta;
                      if (item.quantity < 1) _items.remove(item);
                    }),
                  )),
                  // Promo code
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))]),
                    child: Row(children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter promo code',
                            hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
                            filled: true, fillColor: AppColors.offWhite, isDense: true,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFDDD9D0))),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFDDD9D0))),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.navy, foregroundColor: AppColors.gold,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                        ),
                        child: Text('Apply', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700)),
                      ),
                    ]),
                  ),
                  // Summary
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order Summary', style: GoogleFonts.playfairDisplay(color: AppColors.navy, fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 14),
                        _summaryRow('Subtotal (${_items.length} items)', 'LKR ${subtotal.toStringAsFixed(0)}', false),
                        _summaryRow('Delivery', 'LKR ${delivery.toStringAsFixed(0)}', false),
                        _summaryRow('Promo Discount', '- LKR ${discount.toStringAsFixed(0)}', true),
                        const Divider(height: 24),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text('Total', style: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.navy)),
                          Text('LKR ${total.toStringAsFixed(0)}', style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.blueMid)),
                        ]),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity, height: 52,
                          child: ElevatedButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gold, foregroundColor: AppColors.navy,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 4, shadowColor: AppColors.gold.withOpacity(0.35),
                            ),
                            child: Text('PROCEED TO CHECKOUT →', style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _summaryRow(String label, String val, bool isDiscount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: GoogleFonts.montserrat(fontSize: 12, color: AppColors.gray)),
        Text(val, style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, color: isDiscount ? Colors.green[700] : AppColors.navy)),
      ]),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final Function(int) onQtyChange;
  const _CartItemCard({required this.item, required this.onRemove, required this.onQtyChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(item.product.imageUrl, width: 80, height: 90, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(width: 80, height: 90, color: AppColors.grayLight)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.product.brand, style: GoogleFonts.montserrat(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.gold, letterSpacing: 1)),
            Text(item.product.name, style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.navy)),
            Text('Size: ${item.selectedSize} | Color: ${item.selectedColor}', style: GoogleFonts.montserrat(fontSize: 10, color: AppColors.gray)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('LKR ${item.totalPrice.toStringAsFixed(0)}', style: GoogleFonts.montserrat(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.blueMid)),
              Row(children: [
                GestureDetector(
                  onTap: () => onQtyChange(-1),
                  child: Container(width: 26, height: 26, decoration: BoxDecoration(color: AppColors.grayLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.remove, size: 12, color: AppColors.navy)),
                ),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text('${item.quantity}', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy))),
                GestureDetector(
                  onTap: () => onQtyChange(1),
                  child: Container(width: 26, height: 26, decoration: BoxDecoration(color: AppColors.grayLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.add, size: 12, color: AppColors.navy)),
                ),
              ]),
            ]),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(onTap: onRemove, child: Text('Remove ×', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.danger))),
            ),
          ]),
        ),
      ]),
    );
  }
}
