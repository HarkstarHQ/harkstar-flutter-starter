import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'session.dart';
// Written by `flutterfire configure`, for your own Firebase project (see README.md).
import 'firebase_options.dart';

/// Harkstar's native library has already started by the time this runs, from the settings in the
/// app's AndroidManifest and Info.plist. Dart only needs Firebase initialised before the first
/// Harkstar call: the package gets the device's push token from FlutterFire.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await session.restore();
  runApp(const ShopApp());
}
