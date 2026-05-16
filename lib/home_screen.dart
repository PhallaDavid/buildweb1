import 'package:flutter/material.dart';
import 'main.dart';
import 'profile_view.dart';
import 'theme/app_theme.dart';
import 'notifications_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import 'category_screen.dart';
import 'bookings_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'ទាំងអស់', 'icon': Icons.grid_view_rounded},
    {'name': 'រថយន្ត', 'icon': Icons.directions_car_filled_outlined},
    {'name': 'ម៉ូតូ', 'icon': Icons.moped_outlined},
    {'name': 'កង់', 'icon': Icons.directions_bike_outlined},
  ];

  final List<Map<String, dynamic>> _vehicles = [
    {
      'name': 'Tesla Model 3',
      'category': 'រថយន្ត',
      'price': '85',
      'rating': '4.9',
      'image': 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=400&q=80',
    },
    {
      'name': 'Honda Super Cub',
      'category': 'ម៉ូតូ',
      'price': '15',
      'rating': '4.8',
      'image': 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400&q=80',
    },
    {
      'name': 'Giant Escape 3',
      'category': 'កង់',
      'price': '8',
      'rating': '4.7',
      'image': 'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=400&q=80',
    },
    {
      'name': 'Range Rover Sport',
      'category': 'រថយន្ត',
      'price': '120',
      'rating': '5.0',
      'image': 'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?w=400&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        bool isKhmer = locale.languageCode == 'km';
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: SafeArea(
            child: _buildCurrentView(isKhmer),
          ),
          bottomNavigationBar: Container(
            margin: const EdgeInsets.only(left: 24, right: 24, bottom: 32),
            height: 70,
            decoration: BoxDecoration(
              gradient: primaryGradient, 
              borderRadius: BorderRadius.circular(35),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(0, Icons.home_filled, isKhmer ? 'ទំព័រដើម' : 'Home'),
                  _buildNavItem(1, Icons.grid_view_rounded, isKhmer ? 'ប្រភេទ' : 'Category'),
                  _buildNavItem(2, Icons.calendar_month_rounded, isKhmer ? 'ការកក់' : 'Bookings'),
                  _buildNavItem(3, Icons.favorite_rounded, isKhmer ? 'ពេញចិត្ត' : 'Favorites'),
                  _buildNavItem(4, Icons.person_rounded, isKhmer ? 'ប្រវត្តិរូប' : 'Profile'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrentView(bool isKhmer) {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeContent(isKhmer);
      case 1:
        return const CategoryScreen();
      case 2:
        return const BookingsScreen();
      case 3:
        return const WishlistScreen();
      case 4:
        return const ProfileView();
      default:
        return Center(
          child: Text(
            isKhmer ? 'នឹងមកដល់ឆាប់ៗនេះ' : 'Coming Soon',
            style: TextStyle(fontSize: 18, color: Theme.of(context).hintColor),
          ),
        );
    }
  }

  Widget _buildHomeContent(bool isKhmer) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // --- FIXED HEADER AREA ---
        Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          decoration: BoxDecoration(
            gradient: primaryGradient,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryAccent.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 1.5),
                        ),
                        child: ClipOval(
                          child: Image.network(
                            'https://ui-avatars.com/api/?name=Sopheak+Vann&background=EFEFEF&color=3D404A',
                            errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isKhmer ? 'សួស្តី,' : 'Hello,',
                            style: const TextStyle(fontSize: 14, color: Colors.white70),
                          ),
                          Text(
                            isKhmer ? 'សុភ័ក្ត្រ វណ្ណ' : 'Sopheak Vann',
                            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CartScreen()),
                          );
                        },
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white24, width: 1.5),
                              ),
                              child: const Icon(Icons.shopping_bag_outlined, size: 24, color: Colors.white),
                            ),
                            ValueListenableBuilder<List<Map<String, dynamic>>>(
                              valueListenable: cartNotifier,
                              builder: (context, cartItems, _) {
                                if (cartItems.isEmpty) return const SizedBox();
                                return Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: AppTheme.primaryAccent, shape: BoxShape.circle),
                                    child: Text(
                                      '${cartItems.length}',
                                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                          );
                        },
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white24, width: 1.5),
                              ),
                              child: const Icon(Icons.notifications_outlined, size: 24, color: Colors.white),
                            ),
                            Positioned(
                              right: 4,
                              top: 4,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(color: AppTheme.primaryAccent, shape: BoxShape.circle),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // --- SEARCH BAR ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppTheme.secondaryMuted),
                    const SizedBox(width: 12),
                    Text(
                      isKhmer ? 'ស្វែងរកយានជំនិះ...' : 'Search vehicles...',
                      style: const TextStyle(color: AppTheme.secondaryMuted, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // --- SCROLLABLE CONTENT AREA ---
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
            // --- CATEGORIES ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isKhmer ? 'ប្រភេទយានជំនិះ' : 'Categories',
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  isKhmer ? 'មើលទាំងអស់' : 'View All',
                  style: TextStyle(fontSize: 14, color: theme.colorScheme.primary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = index == 0;
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      gradient: isSelected ? primaryGradient : null,
                      color: isSelected ? null : theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : theme.dividerColor,
                        width: 1.5,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        Icon(
                          _categories[index]['icon'],
                          size: 18,
                          color: isSelected ? Colors.white : theme.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKhmer ? _categories[index]['name'] : _getEnglishCategoryName(_categories[index]['name']),
                          style: TextStyle(
                            color: isSelected ? Colors.white : theme.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // --- PRODUCTS BY CATEGORY ---
            _buildCategoryRow(isKhmer ? 'រថយន្ត' : 'Cars', 'រថយន្ត', theme, isKhmer),
            _buildCategoryRow(isKhmer ? 'ម៉ូតូ' : 'Motos', 'ម៉ូតូ', theme, isKhmer),
            _buildCategoryRow(isKhmer ? 'កង់' : 'Bikes', 'កង់', theme, isKhmer),
            const SizedBox(height: 80), // Padding for bottom nav
          ],
        ),
      ),
    ),
    ),
    ],
    );
  }

  Widget _buildCategoryRow(String title, String categoryFilter, ThemeData theme, bool isKhmer) {
    final filteredVehicles = _vehicles.where((v) => v['category'] == categoryFilter).toList();
    if (filteredVehicles.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: theme.textTheme.titleLarge,
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: theme.hintColor),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 240, // Height for the horizontal list
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filteredVehicles.length,
            itemBuilder: (context, index) {
              final vehicle = filteredVehicles[index];
              return _buildProductCard(vehicle, theme, isKhmer);
            },
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildProductCard(Map<String, dynamic> vehicle, ThemeData theme, bool isKhmer) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(vehicle: vehicle),
          ),
        );
      },
      child: Container(
        width: 170, // Fixed width for horizontal scrolling cards
        margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.dividerColor, width: 1.5), // Added border as requested
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                    image: DecorationImage(
                      image: NetworkImage(vehicle['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                    valueListenable: wishlistNotifier,
                    builder: (context, wishlistItems, _) {
                      bool isWishlisted = wishlistItems.any((item) => item['name'] == vehicle['name']);
                      return GestureDetector(
                        onTap: () {
                          final newList = List<Map<String, dynamic>>.from(wishlistItems);
                          String message;
                          if (isWishlisted) {
                            newList.removeWhere((item) => item['name'] == vehicle['name']);
                            message = '${vehicle['name']} removed from wishlist';
                          } else {
                            newList.add(vehicle);
                            message = '${vehicle['name']} added to wishlist';
                          }
                          wishlistNotifier.value = newList;
                          
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(message),
                              backgroundColor: isWishlisted ? theme.hintColor : Colors.redAccent,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            isWishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            size: 16,
                            color: isWishlisted ? Colors.redAccent : AppTheme.primaryAccent,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vehicle['name'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isKhmer ? vehicle['category'] : _getEnglishCategoryName(vehicle['category']),
                      style: theme.textTheme.bodySmall,
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppTheme.primaryAccent, size: 12),
                        const SizedBox(width: 2),
                        Text(
                          vehicle['rating'],
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: theme.primaryColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: theme.colorScheme.onSurface, 
                          fontWeight: FontWeight.bold
                        ),
                        children: [
                          TextSpan(text: '\$${vehicle['price']}', style: const TextStyle(fontSize: 18)),
                          TextSpan(text: isKhmer ? '/ថ្ងៃ' : '/day', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
                        ],
                      ),
                    ),
                    ValueListenableBuilder<List<Map<String, dynamic>>>(
                      valueListenable: cartNotifier,
                      builder: (context, cartItems, _) {
                        bool isInCart = cartItems.any((item) => item['name'] == vehicle['name']);
                        return GestureDetector(
                          onTap: () {
                            final currentCart = List<Map<String, dynamic>>.from(cartItems);
                            String message;
                            if (isInCart) {
                              currentCart.removeWhere((item) => item['name'] == vehicle['name']);
                              message = '${vehicle['name']} removed from cart';
                            } else {
                              currentCart.add(vehicle);
                              message = '${vehicle['name']} added to cart';
                            }
                            cartNotifier.value = currentCart;
                            
                            ScaffoldMessenger.of(context).clearSnackBars();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                backgroundColor: isInCart ? theme.hintColor : AppTheme.primaryAccent,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              gradient: isInCart ? null : primaryGradient,
                              color: isInCart ? theme.colorScheme.surface : null,
                              border: isInCart ? Border.all(color: AppTheme.primaryAccent, width: 1.5) : null,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: isInCart ? null : [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              isInCart ? Icons.check_circle_rounded : Icons.shopping_bag_outlined,
                              size: 16,
                              color: isInCart ? AppTheme.primaryAccent : Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  String _getEnglishCategoryName(String khmer) {
    switch (khmer) {
      case 'ទាំងអស់': return 'All';
      case 'រថយន្ត': return 'Cars';
      case 'ម៉ូតូ': return 'Motos';
      case 'កង់': return 'Bikes';
      default: return khmer;
    }
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
