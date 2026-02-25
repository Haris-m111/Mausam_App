import 'package:flutter/material.dart';
import 'package:mausam_app/Worker/worker.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatefulWidget {
  @override
  _LoadingState createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {

  String? city = "Lahore";
  String? temp;
  String? hum;
  String? air_speed;
  String? des;
  String? main;
  String? icon;

  // Flag to prevent infinite loops
  bool isDataLoading = false;

  void startApp(String city) async {
    // 1. Fetch Data
    worker instance = worker(location: city);
    await instance.getData();

    temp = instance.temp;
    hum = instance.humidity;
    air_speed = instance.air_speed;
    des = instance.description;
    main = instance.main;
    icon = instance.icon;

    // 2. Wait briefly (optional, just for effect)
    Future.delayed(Duration(seconds: 2), () {
      // FIX: Check if widget is still on screen before navigating
      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        "/home",
        arguments: {
          "temp_value": temp,
          "hum_value": hum,
          "air_speed_value": air_speed,
          "des_value": des,
          "mian_value": main,
          "icon_value": icon,
          "city_value": city,
        },
      );
    });
  }

  @override
  void initState() {
    super.initState();
  }

  // FIX: Use didChangeDependencies instead of build for safe argument handling
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Only run this logic ONCE
    if (!isDataLoading) {
      isDataLoading = true; // Mark as loading so it doesn't run again

      // Safe way to get arguments
      final args = ModalRoute.of(context)?.settings.arguments;

      // If arguments exist (meaning user searched for a city)
      if (args != null && args is Map) {
        // Update city if searchText is provided
        if (args['searchText'] != null) {
          city = args['searchText'];
        }
      }

      // Start the app with the final city name
      startApp(city!);
    }
  }

  @override
  Widget build(BuildContext context) {
    // REMOVED startApp() from here to stop the loop

    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              ClipOval(
                child: Image.asset(
                  "assets/images/malogo.png",
                  width: 135,
                  height: 135,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Mausam App",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                  color: Colors.white, // Added white for visibility
                ),
              ),
              SizedBox(height: 7),
              Text(
                "Made by Haris",
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.white70
                ),
              ),
              SizedBox(height: 30),
              SpinKitWave(color: Colors.white, size: 50.0),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.blue[300],
    );
  }
}
