import 'package:flutter/material.dart' hide SearchBar;
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/weather_card.dart';
import '../widgets/search_bar.dart';
import 'favorite_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeatherWise 🌤️'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoriteScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 50, color: Colors.red),
                  const SizedBox(height: 20),
                  Text(
                    'Error: ${provider.error}',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (provider.currentWeather != null) {
                        provider.fetchWeather(provider.currentWeather!.city);
                      }
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }
          
          return Column(
            children: [
              SearchBar(
                onSearch: (city) {
                  provider.fetchWeather(city);
                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: provider.currentWeather != null
                        ? Column(
                            children: [
                              WeatherCard(weather: provider.currentWeather!),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (provider.currentWeather != null)
                                    _buildFavoriteButton(context, provider),
                                  const SizedBox(width: 10),
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.refresh),
                                    label: const Text('Perbarui'),
                                    onPressed: () {
                                      provider.fetchWeather(provider.currentWeather!.city);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          )
                        : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.cloud,
                                  size: 100,
                                  color: Theme.of(context).primaryColor,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  'Cari kota untuk melihat cuaca',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Theme.of(context).textTheme.bodyLarge?.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return FloatingActionButton(
            onPressed: () {
              themeProvider.toggleTheme();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    themeProvider.isDarkMode 
                      ? 'Dark Mode diaktifkan' 
                      : 'Light Mode diaktifkan',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
          );
        },
      ),
    );
  }
  
  Widget _buildFavoriteButton(BuildContext context, WeatherProvider provider) {
    final city = provider.currentWeather!.city;
    final isFavorite = provider.isFavorite(city);
    
    return ElevatedButton.icon(
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
      label: Text(isFavorite ? 'Favorit' : 'Tambah Favorit'),
      style: ElevatedButton.styleFrom(
        backgroundColor: isFavorite 
          ? Colors.pink 
          : Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      onPressed: () {
        if (isFavorite) {
          provider.removeFromFavorites(city);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$city dihapus dari favorit')),
          );
        } else {
          provider.addToFavorites(city);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$city ditambahkan ke favorit')),
          );
        }
      },
    );
  }
}