
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../features/notifcation/logic/notification_counter.dart';
import '../../main.dart';
import '../routing/routes.dart';

class FirebaseNotification {
  final NotificationCounterCubit notificationCounterCubit;

  FirebaseNotification(this.notificationCounterCubit);

  final _firebaseMessaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> initializeNotification() async {
    // 1. Demander les permissions
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    // 2. Récupérer le token FCM (utile pour debug)
    String? token = await _firebaseMessaging.getToken();
    print("FCM token : $token");

    // 3. Initialiser la notification locale
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettings = InitializationSettings(android: androidSettings);

    await _localNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        navigatorKey.currentState?.pushNamed(Routes.notificationScreen);
      },
    );

    // 4. Écoute des messages en foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground message: ${message.notification?.title}");
      showLocalNotification(message);
      notificationCounterCubit.incrementNotifications(); // ✅ Ajouté ici
    });

    // 5. Gérer les notifications en background / terminated
    handleBackgroundNotification();
  }

  void showLocalNotification(RemoteMessage message) {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null && android != null) {
      const androidDetails = AndroidNotificationDetails(
        'delivio_channel_id',
        'Delivio Notifications',
        channelDescription: 'Notifications pour Delivio',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
      );

      const notificationDetails = NotificationDetails(android: androidDetails);

      _localNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        notificationDetails,
      );
    }
  }

  void handleNotification(RemoteMessage? message) {
    if (message == null) return;
    navigatorKey.currentState?.pushNamed(Routes.notificationScreen);
  }

  Future<void> handleBackgroundNotification() async {
    // Lorsque l'app est terminée et on la lance via notification
    FirebaseMessaging.instance.getInitialMessage().then(handleNotification);

    // Lorsque l'app est en background et qu'on clique sur la notif
    FirebaseMessaging.onMessageOpenedApp.listen(handleNotification);
  }
}