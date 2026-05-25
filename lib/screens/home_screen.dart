import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController controller =
      TextEditingController();

  final WeatherService service =
      WeatherService();

  WeatherModel? weather;

  bool isLoading = false;

  String errorMessage = '';

  Future<void> searchWeather() async {

    String city = controller.text.trim();

    if (city.isEmpty) return;

    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {

      final result =
          await service.fetchWeather(city);

      setState(() {
        weather = result;
      });

    } catch (e) {

      setState(() {
        weather = null;
        errorMessage =
            'Cidade não encontrada ou sem internet';
      });

    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Previsão do Tempo'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Digite uma cidade',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: searchWeather,
                child: const Text('Buscar'),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const CircularProgressIndicator(),

            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 18,
                ),
              ),

            if (weather != null)
              Expanded(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    Text(
                      weather!.cityName,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Image.network(
                      'https://openweathermap.org/img/wn/${weather!.icon}@2x.png',
                    ),

                    Text(
                      '${weather!.temperature.toStringAsFixed(1)} °C',
                      style: const TextStyle(
                        fontSize: 40,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Umidade: ${weather!.humidity}%',
                      style: const TextStyle(
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      weather!.description,
                      style: const TextStyle(
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}