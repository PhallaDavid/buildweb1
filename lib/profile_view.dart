import 'package:flutter/material.dart';
import 'main.dart';
import 'theme/app_theme.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        bool isKhmer = locale.languageCode == 'km';
        bool isDarkMode = themeNotifier.value == ThemeMode.dark;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // --- PROFILE HEADER ---
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: theme.dividerColor, width: 3),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              'https://ui-avatars.com/api/?name=Sopheak+Vann&size=128&background=3D404A&color=fff',
                              errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 60),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              gradient: primaryGradient,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 20),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isKhmer ? 'សុភ័ក្ត្រ វណ្ណ' : 'Sopheak Vann',
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      'sopheak.vann@example.com',
                      style: TextStyle(color: theme.hintColor, fontSize: 14),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              // --- SETTINGS SECTION ---
              _buildSectionTitle(isKhmer ? 'ការកំណត់' : 'Settings'),
              const SizedBox(height: 16),
              
              // Dark Mode Toggle
              _buildSettingTile(
                icon: Icons.dark_mode_outlined,
                title: isKhmer ? 'របៀបងងឹត' : 'Dark Mode',
                trailing: Switch.adaptive(
                  value: isDarkMode,
                  activeColor: AppTheme.primaryAccent,
                  onChanged: (value) {
                    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                    setState(() {});
                  },
                ),
              ),
              
              // Language Selection
              _buildSettingTile(
                icon: Icons.language_outlined,
                title: isKhmer ? 'ភាសា' : 'Language',
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        localeNotifier.value = const Locale('km', 'KH');
                        setState(() {});
                      },
                      child: _buildLangChip('ខ្មែរ', isKhmer),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        localeNotifier.value = const Locale('en', 'US');
                        setState(() {});
                      },
                      child: _buildLangChip('EN', !isKhmer),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              _buildSectionTitle(isKhmer ? 'គណនី' : 'Account'),
              const SizedBox(height: 16),
              
              _buildSettingTile(
                icon: Icons.person_outline,
                title: isKhmer ? 'កែសម្រួលព័ត៌មាន' : 'Edit Profile',
                onTap: () {},
              ),
              _buildSettingTile(
                icon: Icons.notifications_none_rounded,
                title: isKhmer ? 'ការជូនដំណឹង' : 'Notifications',
                onTap: () {},
              ),
              _buildSettingTile(
                icon: Icons.security_outlined,
                title: isKhmer ? 'សុវត្ថិភាព' : 'Security',
                onTap: () {},
              ),
              
              const SizedBox(height: 40),
              // Logout Button
              GestureDetector(
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.red.withOpacity(0.2)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    isKhmer ? 'ចាកចេញ' : 'Log Out',
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 100), 
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor, width: 1),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Icon(icon, color: AppTheme.primaryAccent),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        trailing: trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 16, color: theme.hintColor),
      ),
    );
  }

  Widget _buildLangChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: isSelected ? primaryGradient : null,
        color: isSelected ? null : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isSelected ? Colors.transparent : Theme.of(context).dividerColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Theme.of(context).primaryColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
