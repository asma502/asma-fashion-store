import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 14, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      product.imageUrl,
                      width: double.infinity, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: AppColors.grayLight, child: const Icon(Icons.image, color: AppColors.gray)),
                    ),
                  ),
                  if (product.isNew)
                    Positioned(top: 8, left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(10)),
                        child: Text('NEW', style: GoogleFonts.montserrat(color: AppColors.navy, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                      ),
                    ),
                  if (product.originalPrice != null && !product.isNew)
                    Positioned(top: 8, left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.red[400], borderRadius: BorderRadius.circular(10)),
                        child: Text('SALE', style: GoogleFonts.montserrat(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                      ),
                    ),
                  Positioned(top: 8, right: 8,
                    child: Container(
                      width: 28, height: 28,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                      child: Icon(
                        product.isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: product.isWishlisted ? Colors.red : AppColors.gray,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(product.brand, style: GoogleFonts.montserrat(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.gold, letterSpacing: 1)),
                      Text(product.name, style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.navy), maxLines: 2, overflow: TextOverflow.ellipsis),
                    ]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('LKR ${product.price.toStringAsFixed(0)}',
                            style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.blueMid)),
                          if (product.originalPrice != null)
                            Text('LKR ${product.originalPrice!.toStringAsFixed(0)}',
                              style: GoogleFonts.montserrat(fontSize: 10, color: AppColors.gray, decoration: TextDecoration.lineThrough)),
                        ]),
                        Container(
                          width: 26, height: 26,
                          decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.add, color: AppColors.gold, size: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
