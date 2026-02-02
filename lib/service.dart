import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:weatherapp/weathermodel.dart';

class Service {
  static const String _baseUrl =
      "http://api.weatherapi.com/v1/current.json";
  static const String _apiKey =
      "4470c16c01944a3888465423261701";

  Future<Weather> getWeatherByLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied");
    }

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    final Uri url = Uri.parse(
      "$_baseUrl?key=$_apiKey&q=${position.latitude},${position.longitude}&aqi=no",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }

  Future<Weather> getWeatherByCity(String city) async {
    final Uri url = Uri.parse(
      "$_baseUrl?key=$_apiKey&q=$city&aqi=no",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }
}
 