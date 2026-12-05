import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

bool _asked = false;

/// Asks once per launch for permission to show notifications, on iOS and on Android 13 and later.
/// Harkstar reports the device's push token on its own, through FlutterFire; this only asks the
/// person.
///
/// Ask when a notification is worth something to them (here, after the first thing goes in the
/// cart), not at the first launch, when most people say no.
Future<void> askToNotify() async {
  if (_asked) return;
  _asked = true;
  try {
    await FirebaseMessaging.instance.requestPermission();
  } catch (error) {
    debugPrint('Could not ask for notification permission: $error');
  }
}
