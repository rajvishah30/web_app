import 'package:flutter/material.dart';
import 'services/weather_service.dart';
import 'models/weather_model.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  WeatherModel? _weather;
  bool _loading = false;
  String? _error;

  Future<void> fetchWeather() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final weather = await WeatherService().getWeather();
      setState(() {
        _weather = weather;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load weather';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Weather App')),
        body: Center(
          child: _loading
              ? const CircularProgressIndicator()
              : _weather != null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Temp: 6C: 	f${_weather!.temp}'),
                    Text('Feels like: ${_weather!.feelsLike}'),
                    Text('Min: ${_weather!.tempMin}'),
                    Text('Max: ${_weather!.tempMax}'),
                    Text('Pressure: ${_weather!.pressure}'),
                    Text('Humidity: ${_weather!.humidity}'),
                    Text('Sea Level: ${_weather!.seaLevel}'),
                    Text('Ground Level: ${_weather!.groundLevel}'),
                    
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: fetchWeather,
                      child: const Text('Refresh'),
                    ),
                  ],
                )
              : _error != null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_error!),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: fetchWeather,
                      child: const Text('Try Again'),
                    ),
                  ],
                )
              : ElevatedButton(
                  onPressed: fetchWeather,
                  child: const Text('Load Weather'),
                ),
        ),
      ),
    );
  }
}
