class Weather {
  final String cityName;
  final double temperature;
  final String mainCondition;
  final String imageicon;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
    required this.imageicon
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
  return Weather(
    cityName: json['location']?['name'] ?? '',
    temperature: json['current']?['temp_c']?.toDouble() ?? 0.0,
    mainCondition: json['current']?['condition']?['text'] ?? '',
    imageicon: json['current']?['condition']?['icon'] ?? '',
  );
}

}
