import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'main.dart'; // For localeNotifier

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, _) {
        bool isKhmer = locale.languageCode == 'km';
        
        final List<Map<String, dynamic>> categories = [
          {
            'name': isKhmer ? 'រថយន្ត' : 'Cars',
            'count': '120+',
            'image': 'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?w=400&q=80',
            'color': Colors.blueGrey,
          },
          {
            'name': isKhmer ? 'ម៉ូតូ' : 'Motos',
            'count': '85+',
            'image': 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400&q=80',
            'color': Colors.deepOrange,
          },
          {
            'name': isKhmer ? 'កង់' : 'Bikes',
            'count': '40+',
            'image': 'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=400&q=80',
            'color': Colors.teal,
          },
          {
            'name': isKhmer ? 'ប្រណិត' : 'Luxury',
            'count': '15+',
            'image': 'https://images.unsplash.com/photo-1563720225384-986167c85854?w=400&q=80',
            'color': Colors.purple,
          },
          {
            'name': isKhmer ? 'ដឹកទំនិញ' : 'Cargo',
            'count': '25+',
            'image': 'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?w=400&q=80',
            'color': Colors.brown,
          },
          {
            'name': isKhmer ? 'អគ្គិសនី' : 'Electric',
            'count': '50+',
            'image': 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=400&q=80',
            'color': Colors.lightGreen,
          },
        ];

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              isKhmer ? 'ប្រភេទយានជំនិះ' : 'Categories',
              style: theme.textTheme.titleLarge,
            ),
            centerTitle: true,
            automaticallyImplyLeading: false, // Hidden because it's a bottom nav tab
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text(
                  isKhmer ? 'ស្វែងរកតាមប្រភេទ' : 'Explore by Category',
                  style: TextStyle(fontSize: 16, color: theme.hintColor),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      return GestureDetector(
                        onTap: () {
                          // Handle category selection
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            image: DecorationImage(
                              image: NetworkImage(cat['image']),
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(
                                Colors.black.withOpacity(0.3),
                                BlendMode.darken,
                              ),
                            ),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                bottom: 16,
                                left: 16,
                                right: 16,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cat['name'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '${cat['count']} ${isKhmer ? 'ជម្រើស' : 'options'}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100), // Padding for bottom nav bar
              ],
            ),
          ),
        );
      },
    );
  }
}
