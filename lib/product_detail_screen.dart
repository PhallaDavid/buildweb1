import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'main.dart'; // For cartNotifier and localeNotifier

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> vehicle;

  const ProductDetailScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, _) {
        bool isKhmer = locale.languageCode == 'km';

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Stack(
            children: [
              // --- SCROLLABLE CONTENT ---
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Hero Image Header
                    Stack(
                      children: [
                        Container(
                          height: 350,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(vehicle['image']),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Gradient overlay for better text contrast
                        Container(
                          height: 350,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.4),
                                Colors.transparent,
                                theme.scaffoldBackgroundColor,
                              ],
                            ),
                          ),
                        ),
                        // Back Button
                        Positioned(
                          top: MediaQuery.of(context).padding.top + 16,
                          left: 16,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface.withOpacity(0.9),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.arrow_back_ios_new, size: 20, color: theme.primaryColor),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // 2. Main Info Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  vehicle['name'],
                                  style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryAccent.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.star, color: AppTheme.primaryAccent, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      vehicle['rating'] ?? '4.8',
                                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryAccent, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isKhmer ? vehicle['category'] : vehicle['category'], 
                            style: TextStyle(color: theme.hintColor, fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          
                          // Description
                          Text(
                            isKhmer ? 'ការពិពណ៌នា' : 'Description',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            isKhmer 
                              ? 'បទពិសោធន៍នៃការបើកបរដ៏អស្ចារ្យជាមួយ ${vehicle['name']}។ ស័ក្តិសមបំផុតសម្រាប់ការធ្វើដំណើរដ៏ប្រណិត និងមានផាសុកភាព។'
                              : 'Experience the ultimate driving comfort and performance with the ${vehicle['name']}. Perfect for both city commuting and long road trips.',
                            style: TextStyle(color: theme.hintColor, fontSize: 15, height: 1.5),
                          ),
                          const SizedBox(height: 32),

                          // Sharing Section
                          Text(
                            isKhmer ? 'ចែករំលែកទៅកាន់មិត្តភក្តិ' : 'Share with Friends',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              _buildShareButton(
                                context: context,
                                icon: Icons.facebook,
                                label: 'Facebook',
                                color: const Color(0xFF1877F2),
                                theme: theme,
                              ),
                              const SizedBox(width: 16),
                              _buildShareButton(
                                context: context,
                                icon: Icons.send,
                                label: 'Telegram',
                                color: const Color(0xFF0088cc),
                                theme: theme,
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 120), // Padding for bottom bar
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // --- BOTTOM ACTION BAR ---
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.fromLTRB(24, 16, 24, MediaQuery.of(context).padding.bottom + 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            isKhmer ? 'តម្លៃសរុប' : 'Total Price',
                            style: TextStyle(color: theme.hintColor, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(color: theme.primaryColor, fontWeight: FontWeight.bold),
                              children: [
                                TextSpan(text: '\$${vehicle['price']}', style: const TextStyle(fontSize: 24)),
                                TextSpan(text: isKhmer ? ' /ថ្ងៃ' : ' /day', style: TextStyle(fontSize: 14, color: theme.hintColor)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      // Add to Cart Button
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
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isInCart ? theme.scaffoldBackgroundColor : AppTheme.primaryAccent.withOpacity(0.1),
                                border: Border.all(
                                  color: isInCart ? theme.dividerColor : Colors.transparent,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                isInCart ? Icons.check_circle_rounded : Icons.add_shopping_cart_rounded,
                                color: isInCart ? AppTheme.primaryAccent : theme.primaryColor,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      // Book Now Button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Proceeding to book ${vehicle['name']}...'),
                                backgroundColor: AppTheme.primaryAccent,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: primaryGradient,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryAccent.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isKhmer ? 'កក់ឥឡូវនេះ' : 'Book Now',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShareButton({required BuildContext context, required IconData icon, required String label, required Color color, required ThemeData theme}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Sharing to $label...'),
              backgroundColor: theme.primaryColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.dividerColor, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
