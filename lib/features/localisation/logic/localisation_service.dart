
import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalisationService {
  final Dio _dio = Dio();
  final String _apiKey = 'AIzaSyDFUn6EuiuNTZ0TsETQ-BhCpmMcvOA7FME';
  Future<String> getCurrentAddress() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final place = placemarks.first;
      return "${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}";
    } catch (e) {
      print("❌ Erreur dans getCurrentAddress: $e");
      rethrow; // pour que l'erreur soit attrapée dans getCurrentLocation
    }
  }


  /* Future<String> getCurrentAddress() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Permission refusée');
      }
    }

    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Service désactivé');
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isNotEmpty) {
      final p = placemarks.first;
      final address = '${p.street}, ${p.postalCode} ${p.locality}';
      await saveAddress(address);
      return address;
    } else {
      throw Exception('Adresse non trouvée');
    }
  } */

  Future<void> saveAddress(String address) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_apiKey, address);
  }

  Future<String?> getSavedAddress() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_apiKey);
  }

  Future<List<String>> getSuggestions(String input) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/place/autocomplete/json',
        queryParameters: {
          'input': input,
          'key': _apiKey,
          'components': 'country:fr',
          'language': 'fr'
        },
      );

      final data = response.data;
      if (data['status'] == 'OK') {
        final predictions = data['predictions'] as List;
        return predictions.map((e) => e['description'] as String).toList();
      } else {
        throw Exception('Erreur de l\'API Google: ${data['status']}');
      }
    } catch (e) {
      rethrow;
    }
  }
}