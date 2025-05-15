
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:delivio_delivery_man/core/helpers/shared_preference_helper.dart';

import 'localisation_service.dart';
import 'localisation_state.dart';

class LocalisationCubit extends Cubit<LocalisationState> {

  final LocalisationService service;
   String? address;

  LocalisationCubit(this.service ) : super(const LocalisationState.initial());

  

  Future<void> loadSavedAddress() async {
    emit(const LocalisationState.loading());
    final address = await service.getSavedAddress();
    emit(LocalisationState.loaded(address ?? '', []));
  }
double? latitude;
double? longitude;

/* Future<void> getCurrentLocation() async {
  emit(LocalisationState.loading());
  try {
    Position position = await Geolocator.getCurrentPosition();
    print(latitude) ;
    print(longitude)  ;
    latitude = position.latitude;
    longitude = position.longitude;

     address = await service.getCurrentAddress();
    emit(LocalisationState.loaded(address, []));
  } catch (e) {
    emit(LocalisationState.error("Erreur de localisation"));
  }
} */


  Future<void> getCurrentLocation() async {
    emit(LocalisationState.loading());
    print("⏳ Tentative de localisation...");

    try {
      // Vérifie les permissions
      LocationPermission permission = await Geolocator.checkPermission();
      print("📍 Permission actuelle : $permission");

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        print("🔄 Nouvelle permission : $permission");

        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          print("❌ Permission refusée");
          emit(LocalisationState.error("Permission refusée"));
          return;
        }
      }

      // Vérifie si la localisation est activée
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      print("📡 Localisation activée : $serviceEnabled");

      if (!serviceEnabled) {
        emit(LocalisationState.error("Activez les services de localisation"));
        return;
      }

      // Position actuelle
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print("✅ Position obtenue : ${position.latitude}, ${position.longitude}");

      latitude = position.latitude;
      longitude = position.longitude;
      // ✅ Save coordinates to SharedPreferences
      await SharedPreferencesHelper().setDouble('latitude', latitude!);
      await SharedPreferencesHelper().setDouble('longitude', longitude!);

      address = await service.getCurrentAddress();
      print("📍 Adresse : $address");

      emit(LocalisationState.loaded(address!, []));
    } catch (e) {
      print("❌ Erreur attrapée : $e");
      emit(LocalisationState.error("Erreur de localisation"));
    }
  }

  Future<void> getSuggestions(String input) async {
    try {
      final suggestions = await service.getSuggestions(input);
      emit(LocalisationState.loaded(input, suggestions));
    } catch (e) {
      emit(LocalisationState.error(e.toString()));
      print("Error getting suggestions: $e");
    }
  }

  void selectSuggestion(String address) {
    service.saveAddress(address);
    emit(LocalisationState.loaded(address, []));
  }
}
