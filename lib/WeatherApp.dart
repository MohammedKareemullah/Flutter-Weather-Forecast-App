import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/Hourly_Forecast.dart';
import 'package:weather_app/Daily_Forecast.dart';
import 'package:http/http.dart' as http;

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  final List<String> _cities = [
    'Mumbai',
    'Delhi',
    'Bengaluru',
    'Kolkata',
    'Chennai',
    'Hyderabad',
    'Ahmedabad',
    'Pune',
    'Surat',
    'Jaipur',
    'Kanpur',
    'Lucknow',
    'Nagpur',
    'Indore',
    'Patna',
    'Bhopal',
    'Ludhiana',
    'Agra',
    'Vadodara',
    'Visakhapatnam',
    'Faridabad',
    'Rajkot',
    'Ghaziabad',
    'Nashik',
    'Pimpri-Chinchwad',
    'Kalyan-Dombivli',
    'Meerut',
    'Jamshedpur',
    'Raipur',
    'Varanasi',
    'Srinagar',
    'Dhanbad',
    'Amritsar',
    'Allahabad',
    'Madurai',
    'Jabalpur',
    'Gwalior',
    'Vijayawada',
    'Jodhpur',
    'Ranchi',
    'Guwahati',
    'Chandigarh',
    'Thiruvananthapuram',
    'Hubli-Dharwad',
    'Amravati',
    'Bhubaneswar',
    'Solapur',
    'Aurangabad',
    'Tiruchirappalli',
    'Coimbatore',
    'Mysore',
    'Kochi',
    'Udaipur',
    'Kota',
    'Salem',
    'Navi Mumbai',
    'Guntur',
    'Dehradun',
    'Erode',
    'Tirunelveli',
    'Bhiwandi',
    'Rourkela',
    'Bilaspur',
    'Warangal',
    'Panaji',
    'Gorakhpur',
    'Jammu',
    'Asansol',
    'Cuttack',
    'Bhavnagar',
    'Jamnagar',
    'Ujjain',
    'Sangli',
    'Aizawl',
    'Shimla',
    'Agartala',
    'Shillong',
    'Itanagar',
    'Kohima',
    'Imphal',
    'Port Blair',
    'Gandhinagar',
    'Durgapur',
    'Nanded',
    'Ajmer',
    'Aligarh',
    'Latur',
    'Mangalore',
    'Nellore',
    'Gulbarga',
    'Dhule',
    'Tiruppur',
    'Haridwar',
    'Bikaner',
    'Muzaffarpur',
    'Gaya',
    'Tumkur',
    'Mirzapur',
    'Mathura',
    'Firozabad',
    'Jhansi',
    'Kurnool',
    'Nizamabad',
    'Karimnagar',
    'Anantapur',
    'Nellore',
    'Kadapa',
    'Chittoor',
    'Tenali',
    'Machilipatnam',
    'Ongole',
    'Eluru',
    'Kurnool',
    'Tadepalligudem',
    'Vizianagaram',
    'Machilipatnam',
    'Rajahmundry',
    'Kakinada',
    'Nellore',
  ];
  String? selectedCity = 'Chennai';

  late Future<Map<String, dynamic>> weatherData;
  Future<Map<String, dynamic>> getWeatherData() async {
    try {
      final res = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$selectedCity&APPID=d2dc4f90fa3e0fad45906757570f21c2',
        ),
      );
      final weather = jsonDecode(res.body);
      //print(weather['cod']);

      if (weather['cod'] != '200') {
        throw 'Unexpected Error 404';
      }

      return weather;
    } catch (e) {
      throw (e.toString());
    }
  }

  @override
  void initState() {
    weatherData = getWeatherData();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            "Weather App",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w300),
          ),
          leading: Icon(Icons.arrow_back, color: Colors.white),
          actions: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Icon(Icons.account_circle, color: Colors.white, size: 40),
            ),
          ],
        ),
        body: FutureBuilder(
          future: weatherData,
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return Center(child: const CircularProgressIndicator.adaptive());
            }
            if (asyncSnapshot.hasError) {
              //print(asyncSnapshot.data);
              return Center(
                child: Text(
                  'An Unexpected Error has Occured',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.red[200],
                  ),
                ),
              );
            }

            final data = asyncSnapshot.data!;
            final temp = data['list'][0]['main']['temp'].toStringAsFixed(1);
            final humid = data['list'][0]['main']['humidity'].toString();
            final pres = data['list'][0]['main']['pressure'].toString();
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, bottom: 20),
                      child: Row(
                        children: [
                          Text(
                            'CITY',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 22,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 100),
                            child: DropdownButton<String>(
                              hint: Text(
                                'select city',
                                style: GoogleFonts.poppins(fontSize: 16),
                              ),
                              value: selectedCity,
                              onChanged: (String? newvalue) {
                                selectedCity = newvalue;
                                setState(() {
                                  weatherData = getWeatherData();
                                });
                              },
                              items: _cities.map<DropdownMenuItem<String>>((
                                String value,
                              ) {
                                return DropdownMenuItem(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: GoogleFonts.poppins(fontSize: 18),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    bottom: 15,
                                    top: 5,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Temperature',
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 25,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 30.0,
                                        ),
                                        child: Icon(Icons.cloud, size: 42),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20.0,
                                        ),
                                        child: Text(
                                          '$temp K',
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(),

                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    bottom: 15,
                                    top: 10,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Humidity',
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 25,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 83.0,
                                        ),
                                        child: Icon(Icons.cloud, size: 42),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20.0,
                                        ),
                                        child: Text(
                                          humid.toString(),
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    bottom: 15,
                                    top: 10,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Pressure',
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 25,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 85.0,
                                        ),
                                        child: Icon(Icons.cloud, size: 42),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20.0,
                                        ),
                                        child: Text(
                                          pres.toString(),
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 30.0, left: 8),
                      child: Text(
                        'Hourly Forecast',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          final temp = data['list'][index + 1]['main']['temp'];
                          final time =
                              "${data['list'][index + 1]['dt_txt'].toString().split(' ')[1].split(':')[0]}:${data['list'][index + 1]['dt_txt'].toString().split(' ')[1].split(':')[1]}";
                          return Hourly_Forecast(
                            temp: temp.toStringAsFixed(1),
                            time: time,
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 23.0, left: 8),
                      child: Text(
                        'Daily Forecast',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          final temp =
                              data['list'][6 +
                                  ((index + 1) * 7)]['main']['temp'];
                          final date =
                              data['list'][6 + ((index + 1) * 7)]['dt_txt']
                                  .toString()
                                  .split(' ')[0]
                                  .replaceAll('-', '.');
                          return Daily_Forecast(
                            temp: temp.toStringAsFixed(1),
                            date: date,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
