import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  TextEditingController citynameCotroler = TextEditingController();

  late var width = MediaQuery.of(context).size.width;
  late var height = MediaQuery.of(context).size.height;
  @override
  Widget build(BuildContext context) {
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 10,),
            IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.black,
                size: 40,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: citynameCotroler,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  hintText: 'Enter your city name',
                  hintStyle: TextStyle(fontSize: 30),
                  labelText: 'City Name',
                  filled: true,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context,citynameCotroler.text);
              },
              child: Center(
                child: Text(
                  'Get Weather',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}

