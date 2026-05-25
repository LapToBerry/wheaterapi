import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {

  // COLOQUE SUA API KEY AQUI
  final String apiKey = '710e4a1e22e7556c2462f691b2953940';

  Future<WeatherModel> fetchWeather(String city) async {

    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric&lang=pt_br';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return WeatherModel.fromJson(data);

    } else {

      throw Exception('Cidade não encontrada');

    }
  }
}