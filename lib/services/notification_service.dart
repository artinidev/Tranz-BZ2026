import 'package:firebase_messaging/firebase_messaging.dart';
import '../utils/app_logger.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    // Request permission
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      AppLogger.log('User granted permission');
      
      // Get token
      String? token = await _firebaseMessaging.getToken();
      AppLogger.log('FCM Token: $token');
      
      // Handle background messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        AppLogger.log('Got a message whilst in the foreground!');
        AppLogger.log('Message data: ${message.data}');

        if (message.notification != null) {
          AppLogger.log('Message also contained a notification: ${message.notification}');
        }
      });
    } else {
      AppLogger.log('User declined or has not accepted permission');
    }
  }

  Future<String?> getDeviceToken() async {
    return await _firebaseMessaging.getToken();
  }
}
