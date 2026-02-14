import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc () : super(AuthInitial()) {
    on<AuthLocationRequested>(_onAuthLocationRequested);
  }
  void _onAuthLocationRequested(AuthLocationRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      //Getting Lat and Lon values
      double lat = position.latitude;
      double lon = position.longitude;
      //Debugging
      print("From AuthBloc: $lat , $lon");
      //After a delay print accurate location
      await Future.delayed(const Duration(seconds: 1), () {
        return emit(AuthSuccess(lat: lat,lon: lon));
      });
    } catch (e) {
      return emit(AuthFailure(e.toString()));
    }
  }
}