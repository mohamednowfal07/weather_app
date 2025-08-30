import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../weather_model.dart';

class WeatherProvider with ChangeNotifier {
  WeatherModel? weather;
  bool isLoading = false;

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    notifyListeners();

    final apiKey = 'a9472fd3dd93561a5e0e3cd29becd519';
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=a9472fd3dd93561a5e0e3cd29becd519&units=metric';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        weather = WeatherModel.fromJson(data);
      }
    } catch (e) {
      print("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}

// Future<void> saveCity(String city) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('last_city', city);
//   }

  
//   Future<void> loadSavedCityWeather() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedCity = prefs.getString('last_city');
//     if (savedCity != null && savedCity.isNotEmpty) {
//       await fetchWeather(savedCity);
//     }
//   }
// }
 