import 'package:flutter/material.dart';
// Pastikan Anda mengimpor file widget tampilan cuaca Anda
import 'weather_display_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Widget utama yang menampilkan data cuaca
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cuaca Kota'),
        centerTitle: true,
      ),
      body: const Center(
        // Panggil WeatherDisplayWidget Anda di sini
        // Ganti 'Jakarta' dengan kota yang ingin Anda tampilkan
        child: WeatherDisplayWidget(city: 'Jakarta'),
      ),
    );
  }
}
