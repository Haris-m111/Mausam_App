import 'package:http/http.dart';
import 'dart:convert';

class worker
{
  String? location;

  //Constructor
  worker({this.location}) {
    location = this.location;
  }

  String? temp;
  String? humidity;
  String? air_speed;
  String? description;
  String? main;
  String? icon;

  //Method
  Future<void> getData() async
  {
    try {
      Response response = await get(Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?q=$location&appid=8c2ba435504ae176657310fc19699928"));
      Map data = jsonDecode(response.body);

      // Check if the city was actually found (cod 200 means success)
      if(data['cod'] != 200){
        throw Exception("City not found");
      }

      //Getting Temp , Humidity
      Map temp_data = data["main"];
      String getHumidity = temp_data["humidity"].toString();

      // Kelvin to Celsius
      double getTemp = temp_data["temp"] - 273.15;

      //Getting Air_Speed
      Map wind = data["wind"];
      // Conversion (approximate) usually m/s to km/h is * 3.6.
      // Your calculation (/ 0.277 or * 3.6) matches logic,
      // but here is the standard km/h conversion:
      double getAir_speed = wind["speed"] * 3.6;

      //Getting Description
      List weather_data = data["weather"];
      Map weather_main_data = weather_data[0];
      String getMain_des = weather_main_data["main"];
      String getDesc = weather_main_data["description"];

      //Assigning Values
      // FIX: Use toStringAsFixed(0) to round to whole numbers (e.g., "-5", "25")
      temp = getTemp.toStringAsFixed(0);
      humidity = getHumidity;
      air_speed = getAir_speed.toStringAsFixed(0); // Rounded to whole number
      description = getDesc;
      main = getMain_des;
      icon = weather_main_data["icon"].toString();

    } catch(e) {
      print("Error in worker: $e");
      // Use shorter strings so they don't overflow in the UI
      temp = "NA";
      humidity = "NA";
      air_speed = "NA";
      description = "Can't Find Data";
      main = "NA";
      icon = "09d"; // specific fallback icon
    }
  }
}
