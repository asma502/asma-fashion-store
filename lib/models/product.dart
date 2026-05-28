class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final String description;
  final List<String> sizes;
  final List<String> colors;
  final double rating;
  final int reviewCount;
  final bool isNew;
  final bool isFeatured;
  bool isWishlisted;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.description,
    required this.sizes,
    required this.colors,
    required this.rating,
    required this.reviewCount,
    this.isNew = false,
    this.isFeatured = false,
    this.isWishlisted = false,
  });
}

class CartItem {
  final Product product;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
}

class SampleData {
  static List<Product> products = [
    Product(
      id: '1',
      name: 'Floral Wrap Dress',
      brand: 'Asma Exclusive',
      category: 'Women',
      price: 7800,
      originalPrice: 9500,
      imageUrl: 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=400&q=80',
      description: 'A lightweight, breathable floral wrap dress perfect for summer days. Crafted from 100% recycled fabric.',
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Coral', 'Black', 'Lavender', 'Teal'],
      rating: 4.8,
      reviewCount: 124,
      isNew: true,
      isFeatured: true,
    ),
    Product(
      id: '2',
      name: 'Silk Maxi Dress',
      brand: 'Asma',
      category: 'Women',
      price: 8500,
      imageUrl: 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=400&q=80',
      description: 'Elegant silk maxi dress with a flowing silhouette, perfect for any occasion.',
      sizes: ['S', 'M', 'L'],
      colors: ['Ivory', 'Black', 'Blush'],
      rating: 4.7,
      reviewCount: 89,
      isFeatured: true,
    ),
    Product(
      id: '3',
      name: 'Slim Fit Chinos',
      brand: 'Asma',
      category: 'Men',
      price: 5200,
      imageUrl: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=400&q=80',
      description: 'Modern slim-fit chinos in premium stretch cotton. Versatile and comfortable.',
      sizes: ['30', '32', '34', '36'],
      colors: ['Navy', 'Khaki', 'Grey'],
      rating: 4.5,
      reviewCount: 67,
      isNew: true,
    ),
    Product(
      id: '4',
      name: 'Leather Tote Bag',
      brand: 'Asma',
      category: 'Bags',
      price: 15500,
      imageUrl: 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&q=80',
      description: 'Premium genuine leather tote bag with spacious interior and elegant gold hardware.',
      sizes: ['One Size'],
      colors: ['Tan', 'Black', 'Burgundy'],
      rating: 4.9,
      reviewCount: 203,
      isFeatured: true,
    ),
    Product(
      id: '5',
      name: 'White Sneakers',
      brand: 'Asma',
      category: 'Shoes',
      price: 9900,
      originalPrice: 14000,
      imageUrl: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=400&q=80',
      description: 'Classic white sneakers with cushioned sole. Style meets comfort.',
      sizes: ['36', '37', '38', '39', '40', '41', '42'],
      colors: ['White', 'White/Gold'],
      rating: 4.6,
      reviewCount: 156,
    ),
    Product(
      id: '6',
      name: 'Linen Blazer',
      brand: 'Asma',
      category: 'Men',
      price: 12900,
      imageUrl: 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=400&q=80',
      description: 'Lightweight linen blazer, perfect for warm weather. A wardrobe essential.',
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Beige', 'Navy', 'White'],
      rating: 4.7,
      reviewCount: 92,
      isFeatured: true,
    ),
    Product(
      id: '7',
      name: 'Boho Midi Skirt',
      brand: 'Asma',
      category: 'Women',
      price: 6200,
      originalPrice: 8000,
      imageUrl: 'https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?w=400&q=80',
      description: 'Free-spirited boho midi skirt with intricate print. Pairs perfectly with any top.',
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['Multicolor', 'Earth Tones'],
      rating: 4.4,
      reviewCount: 78,
    ),
    Product(
      id: '8',
      name: 'Summer Jumpsuit',
      brand: 'Asma',
      category: 'Women',
      price: 9200,
      imageUrl: 'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?w=400&q=80',
      description: 'Chic summer jumpsuit with wide legs and adjustable waist tie.',
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Olive', 'Black', 'Rust'],
      rating: 4.6,
      reviewCount: 54,
      isNew: true,
    ),
  ];

  static List<String> categories = [
    'All', 'Women', 'Men', 'Kids', 'Bags', 'Shoes', 'Jewels'
  ];
}
