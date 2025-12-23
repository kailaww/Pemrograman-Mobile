import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  WeatherModel? _currentWeather;
  List<String> _favoriteCities = [];
  bool _isLoading = false;
  String? _error;
  
  WeatherModel? get currentWeather => _currentWeather;
  List<String> get favoriteCities => _favoriteCities;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  WeatherProvider() {
    loadFavorites();
    loadLastCity();
  }
  
  Future<void> fetchWeather(String city) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final weather = await _apiService.getWeather(city);
      _currentWeather = weather;
      
      await _storageService.saveLastCity(city);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> loadLastCity() async {
    final lastCity = await _storageService.getLastCity();
    if (lastCity != null) {
      await fetchWeather(lastCity);
    }
  }
  
  Future<void> loadFavorites() async {
    _favoriteCities = await _storageService.getFavoriteCities();
    notifyListeners();
  }
  
  Future<void> addToFavorites(String city) async {
    await _storageService.saveFavoriteCity(city);
    await loadFavorites();
  }
  
  Future<void> removeFromFavorites(String city) async {
    await _storageService.removeFavoriteCity(city);
    await loadFavorites();
  }
  
  bool isFavorite(String city) {
    return _favoriteCities.contains(city);
  }
}