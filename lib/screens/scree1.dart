import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:whetherapp/screens/scree2.dart';

class Screen extends StatefulWidget {
  final weatherdata;
  const Screen({super.key, this.weatherdata});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  var apiKey = '112fab3ff90523af296b7c90f105bb07';
  var emoji = "";
  var tempInCal;
  var currentWeather;
  var cityName;

  @override
  void initState() {
    print(widget.weatherdata['name']);
    updateUI(widget.weatherdata);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('images/c.jpg'),
              fit: BoxFit.cover,
            )
        ),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      onPressed: (){
                        print(widget.weatherdata['weather'][0]['main']);
                        updateUI(widget.weatherdata);
                      },
                      icon: const Icon(
                        Icons.near_me,
                        color: Colors.white,
                        size: 30,
                      ),
                  ),
                  const SizedBox(width: 10,),
                  IconButton(
                      onPressed: () async{
                        var cityName = await Navigator.push(context, MaterialPageRoute(builder: (_) => Screen2()));
                        print(cityName);

                        if(cityName != Null || cityName != ""){
                          var weatherData = getWeatherDataFromCityName(cityName);
                          setState(() {
                            updateUI(widget.weatherdata);
                          });
                        }
                      },
                      icon: const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 30,
                      ),
                  ),
                ],
              ),
              Text(
                cityName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                tempInCal+ "\u2103",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$emoji",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 78,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    currentWeather,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
  String kelvinToCal(var temp){
    tempInCal = temp-273.15;
    String tempInString = tempInCal.floor().toString();
    return tempInString;
  }

  void getWeatherDataFromCityName(String cityName) async{

    var cityWeatherAPI = 'https://api.openweathermap.org/data/2.5/weather?q={city name}&appid={API key}';
    var url = Uri.http('api.openweathermap.org','/data/2.5/weather',
        {'q':cityName,
          'appId':apiKey}
    );
    print(url);

    var response = await http.get(url);
    var data = response.body;

    var weatherData = jsonDecode(data);
    updateUI(weatherData);
  }

  void updateUI(weatherData){
    var weatherid = weatherData['weather'][0]['id'];
    if(weatherid > 200 && weatherid < 300){
      setState(() {
        emoji = '🌩️🌩️';
      });
    }
    else if(weatherid > 300 && weatherid <400){
      setState(() {
        emoji = '🌨️';
      });
    }
    else if(weatherid > 500 && weatherid <600){
      setState(() {
        emoji = '🌧️';
      });
    }
    else if(weatherid > 700 && weatherid <800){
      setState(() {
        emoji = '⛈️';
      });
    }
    else if(weatherid >=800){
      setState(() {
        emoji = '🌤️';
      });
    }
    setState(() {
      var temp = weatherData['main']['temp'];
      tempInCal = kelvinToCal(temp);
      currentWeather = weatherData['weather'][0]['main'];
      cityName = weatherData['name'];
    });
  }
}
