import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'package:audioplayers/audioplayers.dart';

/// Utility class for haptic feedback and sound effects
class FeedbackHelper {
  static final AudioPlayer _audioPlayer = AudioPlayer();
  
  /// Light haptic feedback for button taps
  static Future<void> lightImpact() async {
    await HapticFeedback.lightImpact();
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 10);
    }
  }
  
  /// Medium haptic feedback for selections
  static Future<void> mediumImpact() async {
    await HapticFeedback.mediumImpact();
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 20);
    }
  }
  
  /// Heavy haptic feedback for important actions
  static Future<void> heavyImpact() async {
    await HapticFeedback.heavyImpact();
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 50);
    }
  }
  
  /// Selection click feedback
  static Future<void> selectionClick() async {
    await HapticFeedback.selectionClick();
  }
  
  /// Success feedback with sound
  static Future<void> success() async {
    await heavyImpact();
    // You can add a success sound here if you have the audio file
    // await _audioPlayer.play(AssetSource('sounds/success.mp3'));
  }
  
  /// Error feedback with vibration pattern
  static Future<void> error() async {
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(pattern: [0, 100, 50, 100], intensities: [0, 128, 0, 255]);
    }
    // You can add an error sound here if you have the audio file
    // await _audioPlayer.play(AssetSource('sounds/error.mp3'));
  }
  
  /// Notification feedback
  static Future<void> notification() async {
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(pattern: [0, 50, 100, 50], intensities: [0, 128, 0, 128]);
    }
    // You can add a notification sound here if you have the audio file
    // await _audioPlayer.play(AssetSource('sounds/notification.mp3'));
  }
  
  /// Button tap feedback (light + optional sound)
  static Future<void> buttonTap() async {
    await lightImpact();
    // Uncomment if you add a tap sound
    // await _audioPlayer.play(AssetSource('sounds/tap.mp3'));
  }
  
  /// Dispose audio player
  static void dispose() {
    _audioPlayer.dispose();
  }
}
