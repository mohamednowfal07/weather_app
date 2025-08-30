import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'provider/weather_provider.dart';

class WeatherScreen extends StatefulWidget {
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final cityController = TextEditingController();

  // @override
  // void initState() {
  //   super.initState();
  //   Provider.of<WeatherProvider>(
  //     context,
  //     listen: false,
  //   ).fetchWeather("Thanjavur");
  // }

  String formatTime(int timestamp, int timezoneOffset) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
        (timestamp + timezoneOffset) * 24,
        isUtc: true);
    return DateFormat('hh:mm a').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weather;

    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      appBar: AppBar(title: Text('Weather App'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: cityController,
                decoration: InputDecoration(
                  hintText: "Enter city name",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => provider.fetchWeather(cityController.text),
                child: const Text("Get Weather"),
              ),
              const SizedBox(height: 20),
              provider.isLoading
                  ? CircularProgressIndicator()
                  : weather == null
                      ? const Text("Enter a  city view weather",
                          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)))
                      : Expanded(
                          child: ListView(
                            children: [
                              Center(
                                child: Column(
                                  children: [
                                    Text(
                                      weather.cityName,
                                      style: TextStyle(
                                          fontSize: 28, color: Colors.white),
                                    ),
                                    Image.network(
                                      'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                                    ),
                                    Text(
                                      '${weather.temperature.toStringAsFixed(2)} °C',
                                      style: TextStyle(
                                          fontSize: 40,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      weather.description,
                                      style: TextStyle(
                                          fontSize: 20, color: Colors.white70),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(color: Colors.white),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Sunrise:',
                                      style: TextStyle(color: Colors.white)),
                                  Text(
                                      formatTime(
                                          weather.sunrise, weather.timezone),
                                      style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(' Sunset:',
                                      style: TextStyle(color: Colors.white)),
                                  Text(
                                      formatTime(
                                          weather.sunset, weather.timezone),
                                      style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(' Timezone:',
                                      style: TextStyle(color: Colors.white)),
                                  Text(
                                      'UTC${weather.timezone ~/ 3600 >= 0 ? '+' : ''}${weather.timezone ~/ 3600}',
                                      style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(' Sea Level:',
                                      style: TextStyle(color: Colors.white)),
                                  Text('${weather.seaLevel} hPa',
                                      style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Center(
                                child: Text(
                                  ' Day & Night  timezone',
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.white70),
                                ),
                              )
                            ],
                          ),
                        ),
            ],
          ),
        ),
      ),
    );
  }
}
