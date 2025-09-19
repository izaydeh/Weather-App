class Weather {
  final String city; // e.g. "Amman"
  final double temp; // °C
  final double maxTemp; // °C
  final double windSpeed; // m/s
  final int humidity; // %
  final String description; // e.g. "overcast clouds"

  const Weather({
    required this.city,
    required this.temp,
    required this.maxTemp,
    required this.windSpeed,
    required this.humidity,
    required this.description,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['city'] as String,
      temp: (json['temp'] as num).toDouble(),
      maxTemp: (json['maxTemp'] as num).toDouble(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'temp': temp,
      'maxTemp': maxTemp,
      'windSpeed': windSpeed,
      'humidity': humidity,
      'description': description,
    };
  }
}
