import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import 'bookings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showSettings(BuildContext context) {
    bool notificationsEnabled = true;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              title: const Text('Settings'),
              content: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Notifications'),
                subtitle: const Text('Enable app notifications'),
                value: notificationsEnabled,
                activeThumbColor: AppTheme.primaryBlue,
                onChanged: (value) {
                  updateDialog(() {
                    notificationsEnabled = value;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showHelp(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Help & Support'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Need help using TuniHost?'),
            SizedBox(height: 15),
            Text('You can contact our support team at:'),
            SizedBox(height: 8),
            SelectableText(
              'support@tunihost.com',
              style: TextStyle(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'TuniHost helps travelers discover Tunisia '
              'through authentic local experiences.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(
                const ClipboardData(text: 'support@tunihost.com'),
              );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Email address copied!')),
              );
            },
            child: const Text('Copy email'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('About TuniHost'),
        content: const Text(
          'TuniHost is a tourism platform connecting travelers '
          'with local hosts across Tunisia.\n\n'
          'Discover authentic experiences, explore hidden gems, '
          'learn about Tunisian culture, and connect with local people.\n\n'
          'Don\'t just visit Tunisia. Experience it with a local!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.primaryBlue,
              child: Icon(Icons.person, size: 55, color: Colors.white),
            ),

            const SizedBox(height: 16),

            const Text(
              'Guest User',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),

            const Text(
              'guest@tunihost.com',
              style: TextStyle(color: AppTheme.textGrey, fontSize: 14),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your journey, your way.',
              style: TextStyle(color: AppTheme.textGrey, fontSize: 15),
            ),

            const SizedBox(height: 30),

            _buildMenuItem(Icons.bookmark_outline, 'My Bookings', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BookingsScreen()),
              );
            }),

            _buildMenuItem(
              Icons.settings_outlined,
              'Settings',
              () => _showSettings(context),
            ),

            _buildMenuItem(
              Icons.help_outline,
              'Help & Support',
              () => _showHelp(context),
            ),

            _buildMenuItem(
              Icons.info_outline,
              'About TuniHost',
              () => _showAbout(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryBlue),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
