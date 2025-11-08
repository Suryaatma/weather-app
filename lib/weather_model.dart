class WeatherModel {
  final double temperature;
  final String description;
  final String iconCode;

  // 1. Tambahkan Konstruktor
  WeatherModel({
    required this.temperature,
    required this.description,
    required this.iconCode,
  });

  // 2. Factory Method untuk membuat model dari JSON Map
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      // Parsing data: sesuaikan dengan struktur respons OpenWeather
      temperature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
    );
  }
}