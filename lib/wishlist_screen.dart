import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'main.dart'; // For wishlistNotifier and localeNotifier

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, _) {
        bool isKhmer = locale.languageCode == 'km';
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: theme.primaryColor, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isKhmer ? 'បញ្ជីបំណង' : 'Wishlist',
              style: theme.textTheme.titleLarge,
            ),
            centerTitle: true,
          ),
          body: ValueListenableBuilder<List<Map<String, dynamic>>>(
            valueListenable: wishlistNotifier,
            builder: (context, wishlistItems, _) {
              if (wishlistItems.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border_rounded, size: 80, color: theme.hintColor.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        isKhmer ? 'មិនទាន់មានអ្វីនៅទីនេះទេ' : 'Your wishlist is empty',
                        style: TextStyle(color: theme.hintColor, fontSize: 18),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemCount: wishlistItems.length,
                itemBuilder: (context, index) {
                  final vehicle = wishlistItems[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: theme.dividerColor, width: 1.5),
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
                                child: GestureDetector(
                                  onTap: () {
                                    final newList = List<Map<String, dynamic>>.from(wishlistItems)..removeAt(index);
                                    wishlistNotifier.value = newList;
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface.withOpacity(0.9),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.favorite_rounded,
                                      size: 16,
                                      color: Colors.redAccent,
                                    ),
                                  ),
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
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$${vehicle['price']}',
                                    style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // Add to cart from wishlist
                                      final currentCart = List<Map<String, dynamic>>.from(cartNotifier.value);
                                      if (!currentCart.any((v) => v['name'] == vehicle['name'])) {
                                        currentCart.add(vehicle);
                                        cartNotifier.value = currentCart;
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        gradient: primaryGradient,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.add_shopping_cart_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
