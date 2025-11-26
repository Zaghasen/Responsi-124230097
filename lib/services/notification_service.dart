import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:audioplayers/audioplayers.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {},
    );

    _isInitialized = true;
  }

  Future<void> showFavoriteNotification({
    required String title,
    required bool isAdded,
  }) async {
    await initialize();

    // Play sound
    await _playNotificationSound();

    // Show notification
    const androidDetails = AndroidNotificationDetails(
      'favorite_channel',
      'Favorite Notifications',
      channelDescription: 'Notifications for favorite actions',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.show(
      0,
      isAdded ? '❤️ Added to Favorites' : '💔 Removed from Favorites',
      title,
      notificationDetails,
    );
  }

  Future<void> _playNotificationSound() async {
    try {
      // Play a simple beep sound using a tone
      // You can replace this with a custom sound file if needed
      await _audioPlayer.play(AssetSource('sounds/notification.mp3'));
    } catch (e) {
      // If custom sound fails, system will use default notification sound
      print('Sound play error: $e');
    }
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
