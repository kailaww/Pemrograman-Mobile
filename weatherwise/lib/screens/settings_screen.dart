import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        children: [
          _buildThemeSwitch(context, themeProvider),
          
          _buildListTile(
            context,
            icon: Icons.info,
            title: 'Tentang Aplikasi',
            subtitle: 'WeatherWise v1.0.0',
            onTap: () {
              _showAboutDialog(context);
            },
          ),
          _buildListTile(
            context,
            icon: Icons.api,
            title: 'API',
            subtitle: 'OpenWeatherMap',
            onTap: () {
              _showApiInfo(context);
            },
          ),
          _buildListTile(
            context,
            icon: Icons.storage,
            title: 'Penyimpanan',
            subtitle: 'Shared Preferences',
            onTap: () {},
          ),
          _buildListTile(
            context,
            icon: Icons.code,
            title: 'Teknologi',
            subtitle: 'Flutter + Provider',
            onTap: () {},
          ),
        ],
      ),
    );
  }
  
  Widget _buildThemeSwitch(BuildContext context, ThemeProvider themeProvider) {
    return SwitchListTile(
      title: const Text('Dark Mode'),
      subtitle: Text(_getThemeSubtitle(themeProvider.themeMode)),
      secondary: Icon(
        themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
        color: Colors.amber,
      ),
      value: themeProvider.themeMode == ThemeMode.dark,
      onChanged: (value) {
        themeProvider.setThemeMode(
          value ? ThemeMode.dark : ThemeMode.light,
        );
      },
    );
  }
  
  String _getThemeSubtitle(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Mode terang';
      case ThemeMode.dark:
        return 'Mode gelap';
      case ThemeMode.system:
        return 'Ikuti sistem';
    }
  }
  
  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
  
  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tentang WeatherWise'),
        content: const Text(
          'Aplikasi cuaca sederhana untuk UAS Pemrograman Mobile.\n\n'
          'Fitur:\n'
          '• Cari kota dan lihat cuaca\n'
          '• Simpan kota favorit\n'
          '• Dark Mode\n'
          '• Penyimpanan lokal\n'
          '• State management dengan Provider',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
  
  void _showApiInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informasi API'),
        content: const Text(
          'Aplikasi ini menggunakan API dari OpenWeatherMap.\n\n'
          'Untuk mendapatkan API Key:\n'
          '1. Kunjungi openweathermap.org\n'
          '2. Buat akun gratis\n'
          '3. Dapatkan API Key\n'
          '4. Ganti di api_service.dart',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}