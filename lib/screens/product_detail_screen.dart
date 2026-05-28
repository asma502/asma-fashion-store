import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;
  int _selectedColor = 0;
  int _qty = 1;
  bool _wishlisted = false;

  static const colorMap = [Color(0xFFE8A87C), Color(0xFF3A3A3A), Color(0xFFC5A4D4), Color(0xFF7FB7BE)];

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final discount = p.originalPrice != null
        ? ((1 - p.price / p.originalPrice!) * 100).round()
        : 0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                Stack(
                  children: [
                    Image.network(p.imageUrl, height: 340, width: double.infinity, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(height: 340, color: AppColors.grayLight)),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(width: 36, height: 36,
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                                child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.navy)),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => _wishlisted = !_wishlisted),
                              child: Container(width: 36, height: 36,
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                                child: Icon(_wishlisted ? Icons.favorite : Icons.favorite_border,
                                  size: 18, color: _wishlisted ? Colors.red : AppColors.gray)),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Dots
                    Positioned(
                      bottom: 12, left: 0, right: 0,
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Container(width: 18, height: 6, decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(3))),
                        const SizedBox(width: 5),
                        Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white54, shape: BoxShape.circle)),
                        const SizedBox(width: 5),
                        Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white54, shape: BoxShape.circle)),
                      ]),
                    ),
                  ],
                ),
                // Details
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.brand.toUpperCase(), style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gold, letterSpacing: 1.5)),
                      const SizedBox(height: 6),
                      Text(p.name, style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.navy)),
                      const SizedBox(height: 8),
                      Row(children: [
                        const Icon(Icons.star_rounded, color: AppColors.gold, size: 16),
                        Text(' ${p.rating}', style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.navy)),
                        Text(' (${p.reviewCount} reviews)', style: GoogleFonts.montserrat(fontSize: 11, color: AppColors.gray)),
                      ]),
                      const SizedBox(height: 14),
                      Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                        Text('LKR ${p.price.toStringAsFixed(0)}',
                          style: GoogleFonts.montserrat(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.blueMid)),
                        if (p.originalPrice != null) ...[
                          const SizedBox(width: 10),
                          Text('LKR ${p.originalPrice!.toStringAsFixed(0)}',
                            style: GoogleFonts.montserrat(fontSize: 14, color: AppColors.gray, decoration: TextDecoration.lineThrough)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(10)),
                            child: Text('$discount% OFF', style: GoogleFonts.montserrat(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.red[700])),
                          ),
                        ],
                      ]),
                      const SizedBox(height: 20),
                      // Size
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text('Select Size', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy)),
                        Text('Size Guide', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.gold)),
                      ]),
                      const SizedBox(height: 10),
                      Wrap(spacing: 8, runSpacing: 8, children: p.sizes.map((s) {
                        final active = s == _selectedSize;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedSize = s),
                          child: Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: active ? AppColors.navy : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: active ? AppColors.navy : const Color(0xFFDDD9D0)),
                            ),
                            child: Center(child: Text(s, style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, color: active ? AppColors.gold : AppColors.gray))),
                          ),
                        );
                      }).toList()),
                      const SizedBox(height: 20),
                      // Color
                      Text('Select Color', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy)),
                      const SizedBox(height: 10),
                      Row(children: List.generate(colorMap.length, (i) {
                        final active = i == _selectedColor;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedColor = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            width: active ? 32 : 28, height: active ? 32 : 28,
                            decoration: BoxDecoration(
                              color: colorMap[i], shape: BoxShape.circle,
                              border: Border.all(color: active ? AppColors.gold : Colors.transparent, width: 2.5),
                              boxShadow: active ? [BoxShadow(color: AppColors.gold.withOpacity(0.4), blurRadius: 8, spreadRadius: 1)] : null,
                            ),
                          ),
                        );
                      })),
                      const SizedBox(height: 20),
                      // Description
                      Text('Description', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy)),
                      const SizedBox(height: 8),
                      Text(p.description, style: GoogleFonts.montserrat(fontSize: 12, color: AppColors.gray, height: 1.7)),
                      const SizedBox(height: 20),
                      // Quantity
                      Row(children: [
                        Text('Quantity', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy)),
                        const SizedBox(width: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.grayLight, borderRadius: BorderRadius.circular(12)),
                          child: Row(children: [
                            GestureDetector(
                              onTap: () { if (_qty > 1) setState(() => _qty--); },
                              child: Container(width: 28, height: 28, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                child: const Icon(Icons.remove, size: 14, color: AppColors.navy)),
                            ),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text('$_qty', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.navy))),
                            GestureDetector(
                              onTap: () => setState(() => _qty++),
                              child: Container(width: 28, height: 28, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                child: const Icon(Icons.add, size: 14, color: AppColors.navy)),
                            ),
                          ]),
                        ),
                      ]),
                      const SizedBox(height: 100), // space for bottom bar
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bottom action bar
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(20, 14, 20, MediaQuery.of(context).padding.bottom + 14),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -5))],
              ),
              child: Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _wishlisted = !_wishlisted),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.navy, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('♡ WISHLIST', style: GoogleFonts.montserrat(color: AppColors.navy, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold, foregroundColor: AppColors.navy,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 4, shadowColor: AppColors.gold.withOpacity(0.4),
                    ),
                    child: Text('🛒 ADD TO CART', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
