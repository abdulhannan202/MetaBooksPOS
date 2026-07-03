// import 'dart:io';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// class Firebaseservice {
//   static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin _localNotifications =
//   FlutterLocalNotificationsPlugin();
//
//   /// ===============================
//   /// INIT ALL FIREBASE NOTIFICATIONS
//   /// ===============================
//   static Future<void> initialize() async {
//     await _requestPermission();
//     await _initLocalNotification();
//     await _getToken();
//     _listenForegroundMessages();
//     _listenBackgroundTap();
//   }
//
//   /// ===============================
//   /// REQUEST NOTIFICATION PERMISSION
//   /// ===============================
//   static Future<void> _requestPermission() async {
//     await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
//
//   /// ===============================
//   /// GET FCM TOKEN
//   /// ===============================
//   static Future<String?> getToken() async {
//     String? token = await _messaging.getToken();
//     print("🔥 FCM Token: $token");
//     return token;
//   }
//
//   static Future<void> _getToken() async {
//     await getToken();
//   }
//
//   /// ===============================
//   /// LOCAL NOTIFICATION INIT
//   /// ===============================
//   static Future<void> _initLocalNotification() async {
//     const AndroidInitializationSettings androidInit =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const DarwinInitializationSettings iosInit =
//     DarwinInitializationSettings();
//
//     const InitializationSettings initSettings = InitializationSettings(
//       android: androidInit,
//       iOS: iosInit,
//     );
//
//     await _localNotifications.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (details) {
//         print("Notification Clicked: ${details.payload}");
//       },
//     );
//   }
//
//   /// ===============================
//   /// FOREGROUND NOTIFICATIONS
//   /// ===============================
//   static void _listenForegroundMessages() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("📩 Foreground Notification: ${message.notification?.title}");
//
//       RemoteNotification? notification = message.notification;
//       AndroidNotification? android = message.notification?.android;
//
//       if (notification != null && android != null) {
//         _showLocalNotification(notification);
//       }
//     });
//   }
//
//   /// SHOW LOCAL NOTIFICATION
//   static Future<void> _showLocalNotification(
//       RemoteNotification notification) async {
//     const AndroidNotificationDetails androidDetails =
//     AndroidNotificationDetails(
//       'high_importance_channel',
//       'High Importance Notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     const NotificationDetails details =
//     NotificationDetails(android: androidDetails);
//
//     await _localNotifications.show(
//       0,
//       notification.title,
//       notification.body,
//       details,
//     );
//   }
//
//   /// ===============================
//   /// BACKGROUND / TERMINATED CLICK HANDLING
//   /// ===============================
//   static void _listenBackgroundTap() {
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print("🚀 Notification Clicked (Background): ${message.notification?.title}");
//     });
//   }
// }