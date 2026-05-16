import 'package:flutter/material.dart';
import '../main.dart';
import '../theme/app_theme.dart';
import '../home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  bool _isScanning = false;
  bool _isScanned = false;
  
  // Mock data after scan
  String _scannedName = "";
  String _scannedID = "";

  void _startScan() async {
    setState(() {
      _isScanning = true;
    });

    // Simulate scanning delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isScanning = false;
      _isScanned = true;
      _scannedName = "SOPHEAK VANN";
      _scannedID = "0123456789";
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: theme.primaryColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'ផ្ទៀងផ្ទាត់',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: theme.hintColor,
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                'អត្តសញ្ញាណ',
                style: theme.textTheme.displayLarge,
              ),
              const SizedBox(height: 12),
              Text(
                'ស្កែនអត្តសញ្ញាណប័ណ្ណ ឬលិខិតឆ្លងដែនរបស់អ្នក ដើម្បីរៀបចំប្រវត្តិរូបរបស់អ្នកដោយស្វ័យប្រវត្តិ។',
                style: TextStyle(
                  fontSize: 16,
                  color: theme.hintColor,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 40),

              if (!_isScanning && !_isScanned) _buildInitialScanUI(),
              if (_isScanning) _buildScanningUI(),
              if (_isScanned) _buildScannedResultUI(),
              
              const SizedBox(height: 40),

              // Action Button
              GestureDetector(
                onTap: () {
                  if (!_isScanned) {
                    _startScan();
                  } else {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                      (route) => false,
                    );
                  }
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: primaryGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _isScanned ? 'បញ្ចប់ការរៀបចំ' : 'ចាប់ផ្តើមស្កែន',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              
              if (_isScanned) ...[
                const SizedBox(height: 16),
                Center(
                  child: TextButton(
                    onPressed: () => setState(() => _isScanned = false),
                    child: Text(
                      "ស្កែនម្តងទៀត",
                      style: TextStyle(
                        color: theme.hintColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInitialScanUI() {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: theme.dividerColor, width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            width: 160,
            height: 100,
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: theme.primaryColor.withOpacity(0.1), width: 1),
            ),
            child: Icon(Icons.credit_card_outlined, size: 48, color: theme.primaryColor),
          ),
          const SizedBox(height: 24),
          Text(
            "ស្កែនអត្តសញ្ញាណប័ណ្ណ",
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            "កាន់អត្តសញ្ញាណប័ណ្ណរបស់អ្នកឱ្យនឹងនៅក្នុងស៊ុម",
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.hintColor, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildScanningUI() {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Mock camera frame
          Container(
            width: 240,
            height: 150,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          // Scanning line animation
          Positioned(
            top: 60,
            child: Container(
              width: 240,
              height: 2,
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                boxShadow: [
                  BoxShadow(color: Colors.orangeAccent.withOpacity(0.5), blurRadius: 10, spreadRadius: 2),
                ],
              ),
            ),
          ),
          const Positioned(
            bottom: 20,
            child: Text(
              "កំពុងស្កែន...",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        ],
      ),
    );
  }

  Widget _buildScannedResultUI() {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: theme.dividerColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                child: const Icon(Icons.check, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 12),
              Text(
                "បញ្ជាក់អត្តសញ្ញាណបានជោគជ័យ",
                style: TextStyle(fontWeight: FontWeight.bold, color: theme.primaryColor, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoRow("ឈ្មោះ", _scannedName),
          const SizedBox(height: 16),
          _buildInfoRow("លេខអត្តសញ្ញាណប័ណ្ណ", _scannedID),
          const SizedBox(height: 16),
          _buildInfoRow("ប្រភេទឯកសារ", "អត្តសញ្ញាណប័ណ្ណសញ្ជាតិខ្មែរ"),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1.0),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: theme.primaryColor),
        ),
        const SizedBox(height: 8),
        Divider(color: theme.dividerColor, thickness: 1),
      ],
    );
  }
}
