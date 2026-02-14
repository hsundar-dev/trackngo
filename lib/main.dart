
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:trackngo/bloc/auth_bloc.dart';
import 'package:trackngo/test.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return;
    }
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthBloc(),
      child: MaterialApp(
          title: 'Flutter Demo',
          home: OpenStreetMapExample()
      ),
    );
  }
}

class OpenStreetMapExample extends StatefulWidget {
  @override
  State<OpenStreetMapExample> createState() => _OpenStreetMapExampleState();
}

class _OpenStreetMapExampleState extends State<OpenStreetMapExample> {

  double latitude = 10.959580;
  double longitude = 78.081947;
  // List<LatLng> routes = [LatLng(latitude, longitude)];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // List<LatLng> routePoints = [LatLng(10.959580, 78.081947)];
    return Scaffold(
      appBar: AppBar(
        title: Text("TrackNGo"),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
              ),
            );
          }
          if (state is AuthSuccess) {
            setState(() {
              latitude = state.lat;
              longitude = state.lon;
            });
          }
        },
    builder: (context, state) {
      if (state is AuthLoading) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }
      return Center(
        child: SizedBox(
            width: MediaQuery
                .of(context)
                .size
                .width,
            height: MediaQuery
                .of(context)
                .size
                .height,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(latitude, longitude),
                initialZoom: 14,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.app',
                ),
                CurrentLocationLayer(
                  style: LocationMarkerStyle(
                    marker: const DefaultLocationMarker(),
                    markerSize: const Size.square(20),
                    accuracyCircleColor: Colors.blue.withOpacity(0.1),
                    headingSectorColor: Colors.blue.withOpacity(0.8),
                    headingSectorRadius: 60,
                  ),
                  moveAnimationDuration: Duration.zero, // disable animation
                ),
              ],
            )
        ),
      );
    }
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.all(15.0),
        child: FloatingActionButton(
          onPressed: (){
            context.read<AuthBloc>().add(AuthLocationRequested());
          },
          child: Icon(Icons.gps_fixed),
        ),
      ),
    );
  }
}