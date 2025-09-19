import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:whetherapp/screens/scree1.dart';
import 'package:whetherapp/services/Location.dart';
import 'package:http/http.dart' as http;


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    if(mounted){
      getLocation();
    }
    super.initState();
  }

  void getLocation() async{
    Location location = Location();
    await location.geoLocation();
    double lat = location.latitude;
    double lon = location.longitude;
    print(location.latitude);
    print(location.longitude);

    var apiKey = '112fab3ff90523af296b7c90f105bb07';
    var apiUrl = 'https://api.openweathermap.org/data/2.5/weather?lat={lat}&lon={lon}&exclude={part}&appid={API key}';
    var url = Uri.http('api.openweathermap.org','/data/2.5/weather',{'lat':lat.toString(),'lon':lon.toString(),'appId':apiKey});
    print(url);

    var response = await http.get(url);
    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      print(data);
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => Screen(weatherdata: data))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SpinKitDoubleBounce(
          color: Colors.grey,
          size: 50,
        ),
      )
    );
  }
}
