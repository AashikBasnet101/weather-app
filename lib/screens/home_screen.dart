import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController cityController = TextEditingController();
  Weather? weather;
  String? currentCity;
  bool isLoading = false;

  final Map<String, Map<String, double>> cityCoordinates = {
    // Bagmati Province
    "Kathmandu": {"lat": 27.700769, "lon": 85.300140},
    "Lalitpur": {"lat": 27.6644, "lon": 85.3188},
    "Bhaktapur": {"lat": 27.6710, "lon": 85.4278},
    "Hetauda": {"lat": 27.4160, "lon": 85.0322},
    "Banepa": {"lat": 27.6324, "lon": 85.5217},
    "Dhulikhel": {"lat": 27.6220, "lon": 85.5420},
    "Chitwan": {"lat": 27.5291, "lon": 84.3542},
    "Bharatpur": {"lat": 27.6760, "lon": 84.4359},
    "Panauti": {"lat": 27.5456, "lon": 85.5333},

    // Gandaki Province
    "Pokhara": {"lat": 28.2096, "lon": 83.9856},
    "Baglung": {"lat": 28.2700, "lon": 83.5890},
    "Gorkha": {"lat": 28.0000, "lon": 84.6333},
    "Syangja": {"lat": 28.0000, "lon": 83.8830},
    "Beni": {"lat": 28.3500, "lon": 83.5670},

    // Koshi Province
    "Biratnagar": {"lat": 26.4525, "lon": 87.2718},
    "Dharan": {"lat": 26.8123, "lon": 87.2833},
    "Ilam": {"lat": 26.9094, "lon": 87.9282},
    "Itahari": {"lat": 26.6541, "lon": 87.2718},
    "Jhapa": {"lat": 26.5451, "lon": 87.8930},
    "Dhankuta": {"lat": 26.9839, "lon": 87.3500},

    // Madhesh Province
    "Janakpur": {"lat": 26.7271, "lon": 85.9250},
    "Birgunj": {"lat": 27.0000, "lon": 84.8667},
    "Lahan": {"lat": 26.7170, "lon": 86.4830},
    "Rajbiraj": {"lat": 26.5389, "lon": 86.7479},
    "Kalaiya": {"lat": 27.0167, "lon": 85.0000},

    // Lumbini Province
    "Butwal": {"lat": 27.7000, "lon": 83.4500},
    "Bhairahawa": {"lat": 27.5050, "lon": 83.4497},
    "Kapilvastu": {"lat": 27.5497, "lon": 83.0540},
    "Dang": {"lat": 28.0500, "lon": 82.3000},
    "Ghorahi": {"lat": 28.0500, "lon": 82.4830},
    "Tansen": {"lat": 27.8700, "lon": 83.5500},

    // Karnali Province
    "Surkhet": {"lat": 28.6000, "lon": 81.6330},
    "Dailekh": {"lat": 28.8350, "lon": 81.7090},
    "Jumla": {"lat": 29.2730, "lon": 82.1830},
    "Kalikot": {"lat": 29.0000, "lon": 81.6167},
    "Dolpa": {"lat": 28.9869, "lon": 83.7340},

    // Sudurpaschim Province
    "Dhangadhi": {"lat": 28.7050, "lon": 80.5930},
    "Mahendranagar": {"lat": 28.9630, "lon": 80.1780},
    "Dadeldhura": {"lat": 29.2980, "lon": 80.5830},
    "Baitadi": {"lat": 29.5167, "lon": 80.5167},
    "Doti": {"lat": 29.2700, "lon": 80.9400},
  };

  void fetchCityWeather() async {
    final input = cityController.text.trim().toLowerCase();

    // Find the city key in your map ignoring case
    String? matchedCity = cityCoordinates.keys.firstWhere(
      (city) => city.toLowerCase() == input,
      orElse: () => "",
    );

    if (matchedCity.isEmpty) return; // city not found

    setState(() => isLoading = true);

    final coords = cityCoordinates[matchedCity]!;
    final fetchedWeather = await WeatherService().fetchWeather(
      coords["lat"]!,
      coords["lon"]!,
    );

    setState(() {
      weather = fetchedWeather;
      currentCity = matchedCity; // store the city name
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: cityController,
                decoration: InputDecoration(
                  hintText: "Enter city name (e.g., Kathmandu)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: fetchCityWeather,
                child: const Text("Get Weather"),
              ),
              const SizedBox(height: 20),

              if (isLoading) const Center(child: CircularProgressIndicator()),

              if (weather != null && !isLoading)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      if (currentCity != null)
                        Text(
                          currentCity!,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      const SizedBox(height: 10),
                      const Icon(Icons.cloud, size: 80),
                      const SizedBox(height: 10),
                      Text(
                        "${weather!.temperature}°C",
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Wind Speed: ${weather!.windSpeed} m/s",
                        style: const TextStyle(fontSize: 18),
                      ),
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
