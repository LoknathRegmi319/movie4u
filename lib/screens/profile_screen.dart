import 'package:flutter/material.dart';
import 'watchlist_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.redAccent,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text('Movie Lover',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 32),
          _settingsTile(Icons.bookmark, 'My Watchlist', onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const WatchlistScreen()));
          }),
          _settingsTile(Icons.star, 'Rated Movies', onTap: () {
            _showInfoDialog(context, 'Rated Movies',
                'You have not rated any movies yet. Rate movies from the detail screen.');
          }),
          _settingsTile(Icons.notifications, 'Notifications', onTap: () {
            _showNotificationsDialog(context);
          }),
          _settingsTile(Icons.language, 'Language', onTap: () {
            _showLanguageDialog(context);
          }),
          _settingsTile(Icons.info_outline, 'About', onTap: () {
            _showAboutDialog(context);
          }),
        ],
      ),
    );
  }

  Widget _settingsTile(IconData icon, String title,
          {required VoidCallback onTap}) =>
      ListTile(
        leading: Icon(icon, color: Colors.redAccent),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      );

  void _showInfoDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(message, style: const TextStyle(color: Colors.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('OK', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _showNotificationsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Notifications',
            style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _switchTile('New Releases', true),
            _switchTile('Trending Movies', false),
            _switchTile('Watchlist Reminders', true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('Close', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  Widget _switchTile(String label, bool value) {
    return StatefulBuilder(
      builder: (_, setState) => SwitchListTile(
        title: Text(label, style: const TextStyle(color: Colors.white)),
        value: value,
        activeThumbColor: Colors.redAccent,
        contentPadding: EdgeInsets.zero,
        onChanged: (v) => setState(() => value = v),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    const languages = ['English', 'Spanish', 'French', 'German', 'Japanese'];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title:
            const Text('Language', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages
              .map((lang) => ListTile(
                    title: Text(lang,
                        style: const TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Language set to $lang'),
                        backgroundColor: Colors.grey[800],
                        duration: const Duration(seconds: 2),
                      ));
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Movie4U',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.movie,
          color: Colors.redAccent, size: 40),
      children: [
        const Text(
          'Movie4U is a movie and TV show discovery app powered by TMDB API.',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

