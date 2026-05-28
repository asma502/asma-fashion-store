import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ListingScreen extends StatefulWidget {
  const ListingScreen({super.key});
  @override
  State<ListingScreen> createState() => _ListingScreenState();
}

class _ListingScreenState extends State<ListingScreen> {
  String _selected = 'All';
  final cats = SampleData.categories;

  List<Product> get filtered => _selected == 'All'
      ? SampleData.products
      : SampleData.products.where((p) => p.category == _selected).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text('Collections', style: GoogleFonts.playfairDisplay(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(icon: const Icon(Icons.tune, color: Colors.white), onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 36,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: cats.length,
                itemBuilder: (_, i) {
                  final active = cats[i] == _selected;
                  return GestureDetector(
                    onTap: () => setState(() => _selected = cats[i]),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: active ? AppColors.navy : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: active ? AppColors.navy : const Color(0xFFDDD9D0)),
                      ),
                      child: Text(cats[i],
                        style: GoogleFonts.montserrat(
                          fontSize: 11, fontWeight: FontWeight.w600,
                          color: active ? AppColors.gold : AppColors.gray,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // Count + sort
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${filtered.length} items found', style: GoogleFonts.montserrat(fontSize: 12, color: AppColors.gray)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(border: Border.all(color: const Color(0xFFDDD9D0)), borderRadius: BorderRadius.circular(8)),
                  child: Row(children: [
                    Text('Sort', style: GoogleFonts.montserrat(fontSize: 11, color: AppColors.navy)),
                    const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.navy),
                  ]),
                ),
              ],
            ),
          ),
          // Grid
          Expanded(
            child: filtered.isEmpty
                ? Center(child: Text('No products found', style: GoogleFonts.montserrat(color: AppColors.gray)))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.68,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) => ProductCard(
                      product: filtered[i],
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: filtered[i]))),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
