import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Column(
        children: [
          // App Bar
          Container(
            color: AppColors.navy,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('ASMA FASHION',
                    style: GoogleFonts.playfairDisplay(
                        color: AppColors.gold,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2)),
                const Icon(Icons.notifications_none, color: Colors.white),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Profile Header
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.navy, AppColors.blueMid],
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 60),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.gold, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold.withOpacity(0.4),
                                blurRadius: 16,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.network(
                              'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=200&q=70',
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const CircleAvatar(
                                backgroundColor: AppColors.blue,
                                child: Icon(Icons.person, color: Colors.white, size: 36),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text('Asma Riyaz',
                            style: GoogleFonts.playfairDisplay(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text('asma@email.com',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 12)),
                      ],
                    ),
                  ),

                  // Stats Card
                  Transform.translate(
                    offset: const Offset(0, -32),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 16,
                              offset: const Offset(0, 4))
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Row(
                        children: [
                          _statItem('12', 'Orders'),
                          _divider(),
                          _statItem('5', 'Wishlist'),
                          _divider(),
                          _statItem('3', 'Reviews'),
                        ],
                      ),
                    ),
                  ),

                  // Menu Items
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    child: Column(
                      children: [
                        _menuItem(
                          context,
                          icon: Icons.shopping_bag_outlined,
                          title: 'My Orders',
                          subtitle: 'Track or reorder items',
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => const OrdersScreen())),
                        ),
                        _menuItem(
                          context,
                          icon: Icons.favorite_border,
                          title: 'Wishlist',
                          subtitle: '5 saved items',
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => const WishlistScreen())),
                        ),
                        _menuItem(
                          context,
                          icon: Icons.location_on_outlined,
                          title: 'Saved Addresses',
                          subtitle: '2 addresses',
                          onTap: () {},
                        ),
                        _menuItem(
                          context,
                          icon: Icons.credit_card,
                          title: 'Payment Methods',
                          subtitle: 'Visa ending 4242',
                          onTap: () {},
                        ),
                        _menuItem(
                          context,
                          icon: Icons.edit_outlined,
                          title: 'Edit Profile',
                          subtitle: 'Name, email, phone',
                          onTap: () {},
                        ),
                        _menuItem(
                          context,
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          subtitle: 'Manage preferences',
                          onTap: () {},
                        ),
                        const SizedBox(height: 4),
                        _menuItemDanger(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: GoogleFonts.playfairDisplay(
                  fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.navy)),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(fontSize: 10, color: AppColors.gray)),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 30, color: const Color(0xFFEEEEEE));
  }

  Widget _menuItem(BuildContext context,
      {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                    colors: [AppColors.navy, AppColors.blueMid]),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navy)),
                  Text(subtitle,
                      style: TextStyle(fontSize: 10, color: AppColors.gray)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.gray),
          ],
        ),
      ),
    );
  }

  Widget _menuItemDanger(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                  colors: [Color(0xFFC0392B), Color(0xFFE74C3C)]),
            ),
            child: const Icon(Icons.logout, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sign Out',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFC0392B))),
                Text('Log out of your account',
                    style: TextStyle(fontSize: 10, color: AppColors.gray)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.gray),
        ],
      ),
    );
  }
}
