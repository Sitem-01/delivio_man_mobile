import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationCounterCubit extends Cubit<int> {
  static const _notificationKey = 'notification_counter';

  NotificationCounterCubit() : super(0) {
    _loadNotificationCount();
  }

  // Charger la valeur sauvegardée
  Future<void> _loadNotificationCount() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCount = prefs.getInt(_notificationKey) ?? 0;
    emit(savedCount);
  }

  // Incrémenter
  Future<void> incrementNotifications() async {
    final newCount = state + 1;
    emit(newCount);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_notificationKey, newCount);
  }

  // Décrémenter
  Future<void> decrementNotifications() async {
    if (state > 0) {
      final newCount = state - 1;
      emit(newCount);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_notificationKey, newCount);
    }
  }

  // Réinitialiser
  Future<void> resetNotifications() async {
    emit(0);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_notificationKey, 0);
  }
}