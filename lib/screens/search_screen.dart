import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  final List<String> _trending = [
    'Summer Dresses 🌸',
    'Blazers',
    'Sneakers 👟',
    'Linen Sets',
    'Gold Jewellery',
    'Handbags',
    'Crop Tops',
    'Wide Leg Pants',
  ];

  final List<String> _recent = [
    'Floral Wrap Dress',
    'Leather handbag brown',
    'White linen shirt',
    'Slim chinos navy',
  ];

  List<Product> get _results {
    if (_query.isEmpty) return [];
    return SampleData.products
        .where((p) =>
            p.name.toLowerCase().contains(_query.toLowerCase()) ||
            p.category.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Column(
        children: [
          // Search bar area
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.grayLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: AppColors.gray, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            autofocus: false,
                            decoration: const InputDecoration(
                              hintText: 'Search Asma Fashion...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                  color: AppColors.gray, fontSize: 13),
                            ),
                            style: const TextStyle(
                                fontSize: 13, color: AppColors.navy),
                            onChanged: (val) =>
                                setState(() => _query = val),
                          ),
                        ),
                        if (_query.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _controller.clear();
                              setState(() => _query = '');
                            },
                            child: const Icon(Icons.close,
                                color: AppColors.gray, size: 18),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.tune, color: AppColors.gold, size: 20),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
          Expanded(
            child: _query.isEmpty ? _browseView() : _searchResults(),
          ),
        ],
      ),
    );
  }

  Widget _browseView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Trending
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text('Trending Now',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.w700)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _trending
                  .map((t) => GestureDetector(
                        onTap: () =>
                            setState(() {
                              _query = t.replaceAll(RegExp(r'[^\w\s]'), '').trim();
                              _controller.text = _query;
                            }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFDDDDDD)),
                          ),
                          child: Text(t,
                              style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.navy)),
                        ),
                      ))
                  .toList(),
            ),
          ),

          // Recent Searches
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Text('Recent Searches',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.w700)),
          ),
          ..._recent.map((r) => _recentItem(r)),

          // Popular products
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text('Popular Products',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.w700)),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: 4,
            itemBuilder: (context, i) => ProductCard(
              product: SampleData.products[i],
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(
                          product: SampleData.products[i]))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _recentItem(String text) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0EDE6))),
      ),
      child: Row(
        children: [
          const Icon(Icons.history, size: 16, color: AppColors.gray),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() {
                _query = text;
                _controller.text = text;
              }),
              child: Text(text,
                  style: const TextStyle(fontSize: 13, color: AppColors.navy)),
            ),
          ),
          const Icon(Icons.close, size: 14, color: AppColors.gray),
        ],
      ),
    );
  }

  Widget _searchResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: AppColors.gray),
            const SizedBox(height: 16),
            Text('No results for "$_query"',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 18, color: AppColors.navy)),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: _results.length,
      itemBuilder: (context, i) => ProductCard(
        product: _results[i],
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) =>
                    ProductDetailScreen(product: _results[i]))),
      ),
    );
  }
}
