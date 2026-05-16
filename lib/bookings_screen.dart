import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'main.dart'; // For localeNotifier

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, _) {
        bool isKhmer = locale.languageCode == 'km';
        
        final List<Map<String, dynamic>> bookings = [
          {
            'name': 'Tesla Model 3',
            'status': 'Active',
            'statusKhmer': 'កំពុងជួល',
            'date': 'Oct 24 - Oct 26, 2024',
            'price': '\$170',
            'image': 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=400&q=80',
            'isActive': true,
          },
          {
            'name': 'Honda Super Cub',
            'status': 'Completed',
            'statusKhmer': 'បានបញ្ចប់',
            'date': 'Oct 15 - Oct 16, 2024',
            'price': '\$15',
            'image': 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400&q=80',
            'isActive': false,
          },
          {
            'name': 'Range Rover Sport',
            'status': 'Completed',
            'statusKhmer': 'បានបញ្ចប់',
            'date': 'Sep 10 - Sep 12, 2024',
            'price': '\$240',
            'image': 'https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=400&q=80',
            'isActive': false,
          },
        ];

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              isKhmer ? 'ប្រវត្តិការកក់' : 'My Bookings',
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
                // Tabs for Active / Completed
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: theme.dividerColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            isKhmer ? 'កំពុងដំណើរការ' : 'Active',
                            style: TextStyle(
                              color: theme.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          child: Text(
                            isKhmer ? 'បានបញ្ចប់' : 'Completed',
                            style: TextStyle(
                              color: theme.hintColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                Expanded(
                  child: ListView.builder(
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      final booking = bookings[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: theme.dividerColor, width: 1.5),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    image: DecorationImage(
                                      image: NetworkImage(booking['image']),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              booking['name'],
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: booking['isActive'] 
                                                ? AppTheme.primaryAccent.withOpacity(0.1) 
                                                : Colors.green.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              isKhmer ? booking['statusKhmer'] : booking['status'],
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: booking['isActive'] ? AppTheme.primaryAccent : Colors.green,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Icon(Icons.calendar_month_outlined, size: 14, color: theme.hintColor),
                                          const SizedBox(width: 4),
                                          Text(
                                            booking['date'],
                                            style: TextStyle(color: theme.hintColor, fontSize: 13),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        booking['price'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: theme.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            if (booking['isActive']) ...[
                              const SizedBox(height: 16),
                              Divider(color: theme.dividerColor, height: 1),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).clearSnackBars();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Booking for ${booking['name']} cancelled'),
                                            backgroundColor: Colors.redAccent,
                                            behavior: SnackBarBehavior.floating,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                            duration: const Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: theme.primaryColor,
                                        side: BorderSide(color: theme.dividerColor, width: 1.5),
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      ),
                                      child: Text(isKhmer ? 'លុបចោល' : 'Cancel'),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppTheme.primaryAccent,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                        elevation: 0,
                                      ),
                                      child: Text(isKhmer ? 'មើលព័ត៌មានលម្អិត' : 'View Details'),
                                    ),
                                  ),
                                ],
                              ),
                            ]
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100), // Padding for bottom nav
              ],
            ),
          ),
        );
      },
    );
  }
}
