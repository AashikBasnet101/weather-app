class Weather {
  final double temperature;
  final String description;
  final double windSpeed;

  Weather({
    required this.temperature,
    required this.description,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      temperature: json["current"]["temperature_2m"],
      description: json["current"]["weather_code"].toString(),
      windSpeed: json["current"]["wind_speed_10m"],
    );
  }
}
