import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../controllers/weather_controller.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String email = "";

  final WeatherController weatherController = Get.put(WeatherController());

  @override
  void initState() {
    super.initState();
    loadEmail();

    // Fetch current location weather automatically
    weatherController.getCurrentLocationWeather();
  }

  Future<void> loadEmail() async {
    email = await StorageService.getEmail();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> logout() async {
    await StorageService.logout();

    if (mounted) {
      context.go("/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await weatherController.getCurrentLocationWeather();
        },

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "Welcome",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              Text(
                email,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),

              const SizedBox(height: 25),

              TextField(
                controller: weatherController.cityController,
                decoration: InputDecoration(
                  hintText: "Search City",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  prefixIcon: const Icon(Icons.location_city),

                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      weatherController.searchWeather();
                    },
                  ),
                ),

                onSubmitted: (_) {
                  weatherController.searchWeather();
                },
              ),

              const SizedBox(height: 25),

              Obx(() {
                if (weatherController.loading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (weatherController.weather.value == null) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: Text(
                        "Unable to fetch weather.",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  );
                }

                final weather = weatherController.weather.value!;

                return Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      children: [
                        Text(
                          "Your Current City Weather!!!",
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),

                        const Icon(Icons.cloud, color: Colors.blue, size: 90),

                        const SizedBox(height: 15),

                        Text(
                          weather.city,
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "${weather.temperature.toStringAsFixed(1)} °C",
                          style: const TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          weather.condition,
                          style: const TextStyle(
                            fontSize: 22,
                            color: Colors.blueGrey,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Divider(),

                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                          children: [
                            Column(
                              children: [
                                const Icon(
                                  Icons.water_drop,
                                  color: Colors.blue,
                                ),

                                const SizedBox(height: 5),

                                const Text(
                                  "Humidity",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),

                                Text("${weather.humidity}%"),
                              ],
                            ),

                            Column(
                              children: [
                                const Icon(Icons.air, color: Colors.green),

                                const SizedBox(height: 5),

                                const Text(
                                  "Wind",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),

                                Text("${weather.windSpeed} m/s"),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
