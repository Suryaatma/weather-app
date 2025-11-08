import 'package:flutter/material.dart';
import 'weather_model.dart';
import 'weather_service.dart';

// --- (Data Tiruan untuk Ramalan 7 Hari, karena API Anda tidak mendukungnya) ---
class ForecastData {
  final String time;
  final String iconCode;
  ForecastData(this.time, this.iconCode);
}

final List<ForecastData> mockForecast = [
  ForecastData('Kamis\n16:00', '04d'), // broken clouds
  ForecastData('Kamis\n19:00', '02n'), // few clouds night
  ForecastData('Kamis\n22:00', '04n'), // broken clouds night
  ForecastData('Jum\'at\n01:00', '01n'), // clear night
];
// --------------------------------------------------------------------------

class WeatherDisplayWidget extends StatefulWidget {
  final String city;

  const WeatherDisplayWidget({super.key, required this.city});

  @override
  State<WeatherDisplayWidget> createState() => _WeatherDisplayWidgetState();
}

class _WeatherDisplayWidgetState extends State<WeatherDisplayWidget> {
  late Future<WeatherModel> _weatherData;
  final WeatherService _weatherService = WeatherService();

  @override
  void initState() {
    super.initState();
    _weatherData = _weatherService.fetchWeather(widget.city);
  }

  // Widget untuk membuat kartu ramalan per jam/hari (kotak biru kecil di bawah)
  Widget _buildForecastCard(ForecastData forecast) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF4C8DFD), // Warna biru dari gambar
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            forecast.time,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          Image.network(
            'https://openweathermap.org/img/wn/${forecast.iconCode}@2x.png',
            height: 40,
            width: 40,
            color: Colors.white, // Agar ikon terlihat putih seperti di gambar
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // === APP BAR MIRIP UI ===
      appBar: AppBar(
        automaticallyImplyLeading: false, // Hilangkan tombol back default
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Cuaca',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        actions: [
          // Ganti dengan logo BMKG jika ada, ini adalah placeholder
           
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      
      body: FutureBuilder<WeatherModel>(
        future: _weatherData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
          } else if (snapshot.hasData) {
            final data = snapshot.data!;
            
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. DROPDOWN KECAMATAN ---
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300)
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: Colors.grey),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text('Kecamatan', style: TextStyle(color: Colors.grey)),
                        ),
                        Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                      ],
                    ),
                  ),

                  // --- 2. KARTU CUACA UTAMA ---
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      height: 250, // Sesuaikan tinggi
                      decoration: BoxDecoration(
                        // Ganti dengan gambar latar belakang jembatan jika ada
                        color: Colors.lightBlue[100], 
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Stack(
                        children: [
                          // KIRI ATAS: Waktu & Deskripsi
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Kamis, 16:00 WIB', style: TextStyle(color: Colors.black87)),
                              Text(widget.city, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                              Row(
                                children: [
                                  // Ikon cuaca kecil (Hujan Ringan/Mendung)
                                  Image.network('https://openweathermap.org/img/wn/${data.iconCode}.png', height: 25), 
                                  const SizedBox(width: 5),
                                  Text(data.description.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text('Suhu', style: TextStyle(color: Colors.black54)),
                              Text('${data.temperature.toStringAsFixed(0)}°C', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          // KANAN ATAS: Ikon Awan Besar
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Image.network(
                              'https://openweathermap.org/img/wn/${data.iconCode}@4x.png',
                              height: 100,
                            ),
                          ),

                          // BARIS BAWAH: Detail Cuaca (Menggunakan data tiruan)
                          const Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _WeatherDetailItem(icon: Icons.opacity, label: 'Kelembaban', value: '70 %'),
                                _WeatherDetailItem(icon: Icons.air, label: 'Kec. Angin', value: '20 Km/Jam'),
                                _WeatherDetailItem(icon: Icons.explore, label: 'Arah Angin dari', value: 'Tenggara'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // --- 3. PRAKIRAAN 7 HARI (Hanya 4 item tiruan) ---
                  const SizedBox(height: 20),
                  const Text('Prakiraan 7 Hari', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: mockForecast.length,
                      itemBuilder: (context, index) {
                        return _buildForecastCard(mockForecast[index]);
                      },
                    ),
                  ),
                  
                  // --- 4. GRAFIK TEMPERATUR (Placeholder) ---
                  const SizedBox(height: 20),
                  const Text('Grafik Temperatur', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 80),
                    height: 150,
                    color: Colors.grey[200],
                    child: const Center(child: Text('Placeholder Grafik')),
                  ),

                ],
              ),
            );
          }
          return const Center(child: Text('Tidak ada data cuaca'));
        },
      ),
      
      // === BOTTOM NAVIGATION BAR ===
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'Weather'),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Voice'),
          BottomNavigationBarItem(icon: Icon(Icons.pin_drop), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.wb_sunny), label: 'Sun'),
        ],
      ),
    );
  }
}

// Widget Bantuan untuk Detail Cuaca Kecil di Kartu Utama
class _WeatherDetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherDetailItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.blue[800]),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.black54)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }
}