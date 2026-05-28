import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'listing_screen.dart';
import 'product_detail_screen.dart';
import 'search_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = SampleData.products.where((p) => p.isFeatured).toList();
    final newArrivals = SampleData.products.where((p) => p.isNew).toList();

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('GOOD MORNING 👋', style: GoogleFonts.montserrat(color: Colors.white.withOpacity(0.5), fontSize: 10, letterSpacing: 1)),
            Text('ASMA FASHION', style: GoogleFonts.playfairDisplay(color: AppColors.gold, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 2)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
              ),
              Positioned(top: 6, right: 6,
                child: Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle),
                  child: Center(child: Text('3', style: GoogleFonts.montserrat(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.navy))),
                ),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            _HeroBanner(),
            // Categories
            _SectionHeader('Categories', 'See All', () {}),
            _CategoriesRow(),
            // Featured
            _SectionHeader('Featured', 'See All', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListingScreen()))),
            _FeaturedScroll(featured, context),
            // New Arrivals
            _SectionHeader('New Arrivals', 'See All', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListingScreen()))),
            _ProductGrid(newArrivals.isNotEmpty ? newArrivals : SampleData.products.take(4).toList(), context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft, end: Alignment.centerRight,
          colors: [AppColors.navy, AppColors.blueMid],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -20, right: -20, child: Container(
            width: 180, height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold.withOpacity(0.15),
            ),
          )),
          Positioned(
            right: 0, top: 0, bottom: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
              child: Image.network(
                'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=280&q=80',
                width: 140, fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.3), colorBlendMode: BlendMode.darken,
                errorBuilder: (_, __, ___) => Container(width: 140, color: AppColors.blue),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(20)),
                  child: Text('NEW ARRIVAL', style: GoogleFonts.montserrat(color: AppColors.navy, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1)),
                ),
                const SizedBox(height: 6),
                Text('Summer\nCollection 2025',
                  style: GoogleFonts.playfairDisplay(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, height: 1.2),
                ),
                const SizedBox(height: 4),
                Text('Up to 40% off selected styles', style: GoogleFonts.montserrat(color: Colors.white.withOpacity(0.7), fontSize: 10)),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListingScreen())),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(20)),
                    child: Text('Shop Now →', style: GoogleFonts.montserrat(color: AppColors.navy, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title, actionText;
  final VoidCallback onAction;
  const _SectionHeader(this.title, this.actionText, this.onAction);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.playfairDisplay(color: AppColors.navy, fontSize: 18, fontWeight: FontWeight.w700)),
          GestureDetector(
            onTap: onAction,
            child: Text(actionText, style: GoogleFonts.montserrat(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _CategoriesRow extends StatelessWidget {
  static const cats = [
    {'label': 'Women', 'url': 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=120&q=70'},
    {'label': 'Men', 'url': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=120&q=70'},
    {'label': 'Kids', 'url': 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=120&q=70'},
    {'label': 'Bags', 'url': 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=120&q=70'},
    {'label': 'Shoes', 'url': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=120&q=70'},
    {'label': 'Jewels', 'url': 'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=120&q=70'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cats.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Column(children: [
              Container(
                width: 62, height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: i == 0 ? AppColors.gold : Colors.transparent, width: 2.5),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))],
                ),
                child: ClipOval(
                  child: Image.network(cats[i]['url']!, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: AppColors.grayLight, child: const Icon(Icons.image_not_supported, size: 24, color: AppColors.gray)),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(cats[i]['label']!, style: GoogleFonts.montserrat(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.navy)),
            ]),
          );
        },
      ),
    );
  }
}

class _FeaturedScroll extends StatelessWidget {
  final List<Product> products;
  final BuildContext ctx;
  const _FeaturedScroll(this.products, this.ctx);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        itemBuilder: (_, i) {
          final p = products[i];
          return GestureDetector(
            onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: p))),
            child: Container(
              width: 140, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 14, offset: const Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(p.imageUrl, height: 130, width: double.infinity, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(height: 130, color: AppColors.grayLight)),
                  ),
                  Padding(padding: const EdgeInsets.all(10), child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.name, style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.navy), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text('LKR ${p.price.toStringAsFixed(0)}', style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.gold)),
                    ],
                  )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  final List<Product> products;
  final BuildContext ctx;
  const _ProductGrid(this.products, this.ctx);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemCount: products.length,
        itemBuilder: (_, i) => ProductCard(
          product: products[i],
          onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: products[i]))),
        ),
      ),
    );
  }
}
