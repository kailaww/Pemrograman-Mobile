import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kota Favorit'),
      ),
      body: provider.favoriteCities.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text('Belum ada kota favorit'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: provider.favoriteCities.length,
              itemBuilder: (context, index) {
                final city = provider.favoriteCities[index];
                
                return ListTile(
                  leading: Icon(Icons.location_city, color: Theme.of(context).primaryColor),
                  title: Text(city),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.removeFromFavorites(city);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$city dihapus')),
                      );
                    },
                  ),
                  onTap: () {
                    provider.fetchWeather(city);
                    Navigator.pop(context);
                  },
                );
              },
            ),
    );
  }
}