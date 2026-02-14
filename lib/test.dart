import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   LocationPermission permission = await Geolocator.checkPermission();
//   if (permission == LocationPermission.denied) {
//     permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.denied) {
//       return;
//     }
//   }
//
//   // Get current location
//   Position position = await Geolocator.getCurrentPosition(
//     desiredAccuracy: LocationAccuracy.high,
//     // Consider setting timeout and handling potential errors
//   );
//
//   // Extract latitude and longitude
//   double latitude = position.latitude;
//   double longitude = position.longitude;
//
//   // Display the results
//   print('Latitude: $latitude, Longitude: $longitude');
//
//   // Optionally use the latitude and longitude in your app,
//   // such as displaying location on a map, etc.
// }