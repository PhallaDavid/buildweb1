import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'main.dart'; // For themeNotifier and localeNotifier

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        bool isKhmer = locale.languageCode == 'km';
        
        final List<Map<String, dynamic>> notifications = [
          {
            'title': isKhmer ? 'ការកក់បានជោគជ័យ' : 'Booking Successful',
            'desc': isKhmer ? 'ការកក់ Tesla Model 3 របស់អ្នកត្រូវបានបញ្ជាក់។' : 'Your booking for Tesla Model 3 has been confirmed.',
            'time': isKhmer ? '២ ម៉ោងមុន' : '2 hours ago',
            'icon': Icons.check_circle_outline,
            'color': Colors.green,
            'isNew': true,
          },
          {
            'title': isKhmer ? 'ការបញ្ចុះតម្លៃពិសេស' : 'Special Discount',
            'desc': isKhmer ? 'ទទួលបានការបញ្ចុះតម្លៃ ២០% សម្រាប់រថយន្ត SUV នៅចុងសប្តាហ៍នេះ។' : 'Get 20% off on all SUVs this weekend.',
            'time': isKhmer ? '៥ ម៉ោងមុន' : '5 hours ago',
            'icon': Icons.local_offer_outlined,
            'color': AppTheme.primaryAccent,
            'isNew': true,
          },
          {
            'title': isKhmer ? 'រំលឹកការប្រគល់យានជំនិះ' : 'Return Reminder',
            'desc': isKhmer ? 'សូមកុំភ្លេចប្រគល់ Honda Super Cub ត្រលប់មកវិញនៅម៉ោង ៥ ល្ងាច។' : 'Please remember to return the Honda Super Cub by 5 PM.',
            'time': isKhmer ? '១ ថ្ងៃមុន' : '1 day ago',
            'icon': Icons.access_time,
            'color': theme.colorScheme.primary,
            'isNew': false,
          },
        ];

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
              isKhmer ? 'ការជូនដំណឹង' : 'Notifications',
              style: theme.textTheme.titleLarge,
            ),
            centerTitle: true,
            actions: [
              TextButton(
                onPressed: () {},
                child: Text(
                  isKhmer ? 'សម្អាត' : 'Clear',
                  style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notif = notifications[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: notif['isNew'] ? theme.colorScheme.surface : theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: notif['isNew'] ? theme.colorScheme.primary.withOpacity(0.3) : theme.dividerColor,
                    width: 1.5,
                  ),
                  boxShadow: notif['isNew'] ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ] : null,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: notif['color'].withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(notif['icon'], color: notif['color'], size: 24),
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
                                  notif['title'],
                                  style: TextStyle(
                                    fontWeight: notif['isNew'] ? FontWeight.bold : FontWeight.w600,
                                    fontSize: 16,
                                    color: theme.primaryColor,
                                  ),
                                ),
                              ),
                              if (notif['isNew'])
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppTheme.primaryAccent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            notif['desc'],
                            style: TextStyle(
                              color: theme.hintColor,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            notif['time'],
                            style: TextStyle(
                              color: theme.hintColor.withOpacity(0.7),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
