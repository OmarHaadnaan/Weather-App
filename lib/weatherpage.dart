import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather_application/additonal_info_widget.dart';
import 'package:weather_application/secrets.dart';
import 'package:weather_application/smallCardWIdget.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({
    super.key,
  });

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      String cityName = "London";
      final res = await http.get(
        Uri.parse(
            "https://api.openweathermap.org/data/2.5/forecast?q=$cityName,&APPID=$openWeatherAPIKey"),
      );

      final Data = jsonDecode(res.body);

      //checking if the status code is 200
      if (Data['cod'] != "200") throw "Unexpected error occurr";

      return Data;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
            );
          }
          final data = snapshot.data!;

          final currentTemp = data['list'][0]['main']['temp'];
          final currenwatherSky = data['list'][0]['weather'][0]['main'];
          final humidity = data['list'][0]['main']['humidity'];
          final pressure = data['list'][0]['main']['pressure'];
          final windSpeed = data['list'][0]['wind']['speed'];

          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Text(
                            "$currentTemp K",
                            style: const TextStyle(
                                fontSize: 32, fontWeight: FontWeight.bold),
                          ),
                          Icon(
                            currenwatherSky == 'Clouds' ||
                                    currenwatherSky == 'Rain'
                                ? Icons.cloud
                                : Icons.sunny,
                            size: 64,
                          ),
                          Text(
                            '$currenwatherSky',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  "Hourly Forecast",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: 38,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final curretWeatherSky =
                          data['list'][index + 1]['weather'][0]['main'];
                      final time =
                          DateTime.parse(data['list'][index + 1]['dt_txt']);

                      return SmallCardWidget(
                        time: DateFormat.j().format(time).toString(),
                        icons: curretWeatherSky == 'Clouds' ||
                                curretWeatherSky == 'Rain'
                            ? Icons.cloud
                            : Icons.sunny,
                        tempreature:
                            data['list'][index + 1]['main']['temp'].toString(),
                      );
                    },
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  "Additional Information",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AdditionalInfoWidget(
                      icon: Icons.water_drop,
                      label: "Humidity",
                      subLabel: humidity.toString(),
                    ),
                    AdditionalInfoWidget(
                      icon: Icons.air,
                      label: "Wind Speed",
                      subLabel: windSpeed.toString(),
                    ),
                    AdditionalInfoWidget(
                      icon: Icons.beach_access,
                      label: "Pressure",
                      subLabel: pressure.toString(),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
