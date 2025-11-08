import 'dart:convert';
import 'package:http/http.dart' as http; // Pastikan import ini sudah benar
import 'weather_model.dart'; // Import model data yang Anda buat
// import 'weather_model.dart'; // Jangan lupa import model Anda

class WeatherService {
  // Ganti dengan API Key milik Anda!
  final String apiKey = '289b98915f67aeb1e86a333d9d3eff7e'; 

  // 3. Pindahkan logika fetch ke sini dan lengkapi HTTP call
  Future<WeatherModel> fetchWeather(String city) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      // Data berhasil diambil
      final Map<String, dynamic> data = json.decode(response.body);
      
      // Mengubah JSON (Map) menjadi objek WeatherModel
      return WeatherModel.fromJson(data);
    } else {
      // Gagal mengambil data
      throw Exception('Gagal memuat data cuaca untuk $city. Status Code: ${response.statusCode}');
    }
  }
}