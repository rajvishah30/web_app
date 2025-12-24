import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  Future<WeatherModel?> getWeather() async {
    final Uri url = Uri.parse(
      'https://open-weather13.p.rapidapi.com/city?city=new%20york&lang=EN',
    );
    final headers = {
      'x-rapidapi-key': 'f2a8954a88msh3a0671c023c14ddp1605b3jsn7765e24f1d9c',
      'x-rapidapi-host': 'open-weather13.p.rapidapi.com',
    };
    final response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final WeatherModel weather = WeatherModel.fromJson(jsonData['main']);
      return weather;
    } else {
      return null;
    }
  }
}

