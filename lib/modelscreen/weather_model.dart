class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final int sunrise;
  final int sunset;
  final int timezone;
  final int seaLevel;
  final String icon;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.sunrise,
    required this.sunset,
    required this.timezone,
    required this.seaLevel,
    required this.icon,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['main'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
      timezone: json['timezone'],
      seaLevel: json['main']['sea_level'] ?? 0,
      icon: json['weather'][0]['icon'],
    );
  }
}
