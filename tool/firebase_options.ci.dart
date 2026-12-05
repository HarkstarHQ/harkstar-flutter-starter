// A stand-in for the lib/firebase_options.dart that `flutterfire configure` writes, so CI can
// analyse and test the app without a Firebase project. Not used by the app.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static const FirebaseOptions currentPlatform = FirebaseOptions(
    apiKey: 'ci',
    appId: '1:0:android:0',
    messagingSenderId: '0',
    projectId: 'ci',
  );
}
