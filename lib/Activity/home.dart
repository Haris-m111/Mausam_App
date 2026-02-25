import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchController = new TextEditingController();

  @override
  void initState() {
    super.initState();
    print("This is a init State");
  }

  @override
  void setState(fn) {
    if(mounted) {
      super.setState(fn);
    }
    print("Set State Called");
  }

  @override
  void dispose() {
    searchController.dispose(); // Always dispose controllers
    super.dispose();
    print("Widget Destroyed");
  }

  @override
  Widget build(BuildContext context) {
    // FIX #3: Handle nullable arguments safely to prevent crashes
    Map? info = ModalRoute.of(context)?.settings.arguments as Map?;

    // Use fallback data ("??") to ensure no null values are ever used
    String temp = (info?['temp_value'] ?? "N/A").toString();
    String icon = (info?['icon_value'] ?? "04d").toString(); // Default to cloudy icon
    String getcity = (info?['city_value'] ?? "Unknown City").toString();
    String hum = (info?['hum_value'] ?? "0").toString();
    String des = (info?['des_value'] ?? "No Description").toString();

    // FIX #1: Removed .substring() to prevent crashing. Now it handles any length.
    String air = (info?['air_speed_value'] ?? "0").toString();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Mausam App"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.lightBlueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [Colors.blue[300]!, Colors.blue[100]!],
            ),
          ),
          // FIX #2: Added SingleChildScrollView to prevent screen overflow
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Container(
                  //Search Container
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if ((searchController.text).trim().isEmpty) {
                            print("Blank Search");
                          } else {
                            Navigator.pushReplacementNamed(context, "/loading", arguments: {
                              "searchText": searchController.text,
                            });
                          }
                        },
                        child: Container(
                          child: Icon(Icons.search),
                          margin: EdgeInsets.fromLTRB(3, 0, 7, 0),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          onSubmitted: (value) { // Allows searching with keyboard "enter" key
                            if ((value).trim().isNotEmpty) {
                              Navigator.pushReplacementNamed(context, "/loading", arguments: {
                                "searchText": value,
                              });
                            }
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search any city",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white54,
                        ),
                        margin: EdgeInsets.symmetric(horizontal: 25),
                        padding: EdgeInsets.all(15),
                        child: Row(
                          children: [
                            Image.network("https://openweathermap.org/img/wn/$icon@2x.png",
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.wb_cloudy, size: 50); // Fallback icon on error
                              },
                            ),
                            SizedBox(width: 20),
                            Expanded( // Use expanded to prevent text overflow
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "$des",
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "In $getcity",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white54,
                        ),
                        margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                        padding: EdgeInsets.all(23),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(WeatherIcons.thermometer),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "$temp",
                                  style: TextStyle(fontSize: 70),
                                ),
                                Text(
                                  "°C", // Use degree symbol
                                  style: TextStyle(fontSize: 30),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white54,
                        ),
                        margin: EdgeInsets.fromLTRB(24, 0, 10, 0),
                        padding: EdgeInsets.all(23),
                        height: 200,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [Icon(WeatherIcons.day_windy)],
                            ),
                            SizedBox(height: 25),
                            Text(
                              "$air",
                              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                            ),
                            Text("km/h"),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white54,
                        ),
                        margin: EdgeInsets.fromLTRB(10, 0, 24, 0),
                        padding: EdgeInsets.all(23),
                        height: 200,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [Icon(WeatherIcons.humidity)],
                            ),
                            SizedBox(height: 25),
                            Text(
                              "$hum",
                              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                            ),
                            Text("Percent"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding( // Use Padding instead of a Container
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    children: [
                      Text("Made by Haris"),
                      Text("Data Provided by Openweathermap.org"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
