import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class ApiService {
  // API Key kamu
  static const String _apiKey = '13201a052552d5ebb3a3188cc62732d5';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  
  Future<WeatherModel> getWeather(String city) async {
    // ===== MODE OFFLINE (UNTUK DEMO UAS) =====
    // Kode ini PASTI BEKERJA tanpa internet!
    await Future.delayed(const Duration(seconds: 1)); // Loading efek
    return _createDummyWeather(city);
  }
  
  // ===== FUNGSI BUAT DATA DUMMY =====
  WeatherModel _createDummyWeather(String city) {
    // Data cuaca dummy untuk 5 kota
    final Map<String, Map<String, dynamic>> dummyData = {
      'jakarta': {'temp': 30.5, 'desc': 'Cerah', 'icon': '01d'},
      'bandung': {'temp': 22.0, 'desc': 'Sejuk', 'icon': '03d'}, 
      'surabaya': {'temp': 33.0, 'desc': 'Panas', 'icon': '02d'},
      'yogyakarta': {'temp': 25.0, 'desc': 'Mendung', 'icon': '04d'},
      'bali': {'temp': 28.0, 'desc': 'Berawan', 'icon': '03d'},
    };
    
    // Cek jika kota ada di data dummy
    final String cityLower = city.toLowerCase();
    final Map<String, dynamic> data = 
        dummyData[cityLower] ?? {'temp': 27.0, 'desc': 'Berawan', 'icon': '04d'};
    
    return WeatherModel(
      city: city,
      description: data['desc'] as String,
      temperature: (data['temp'] as num).toDouble(),
      feelsLike: (data['temp'] as num).toDouble() + 2.0,
      humidity: 65,
      windSpeed: 10.0,
      iconCode: data['icon'] as String,
      lastUpdated: DateTime.now(),
    );
  }
  
  // ===== FUNGSI UNTUK MODE ONLINE (BACKUP) =====
  Future<WeatherModel> getWeatherReal(String city) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl?q=$city&appid=$_apiKey&units=metric&lang=id')
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        return _createDummyWeather(city);
      }
    } catch (e) {
      return _createDummyWeather(city);
    }
  }
}