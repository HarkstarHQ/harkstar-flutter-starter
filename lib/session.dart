import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analytics.dart';

class User {
  const User({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  Map<String, String> toJson() => {'id': id, 'name': name, 'email': email};

  static User fromJson(Map<String, dynamic> json) =>
      User(id: json['id'] as String, name: json['name'] as String, email: json['email'] as String);
}

/// Stands in for your sign-in. Use your own user ids: the ones your server knows people by.
const demoUser = User(id: 'demo-user-1', name: 'Alex Demo', email: 'alex@example.com');

const _storageKey = 'session.user';

/// Who is signed in, kept on the device. Harkstar remembers who is signed in across launches too, so
/// the app's session and the library's must stay in step: restore yours at launch and identify again,
/// and reset the library whenever you sign someone out.
class Session extends ChangeNotifier {
  User? _user;

  User? get user => _user;

  /// At launch, while signed in: identify again, as Harkstar's guide asks, so traits stay current.
  Future<void> restore() async {
    final saved = (await SharedPreferences.getInstance()).getString(_storageKey);
    if (saved == null) return;
    _user = User.fromJson(jsonDecode(saved) as Map<String, dynamic>);
    notifyListeners();
    Analytics.signedIn(_user!);
  }

  void signIn(User user) {
    _user = user;
    notifyListeners();
    SharedPreferences.getInstance().then((prefs) => prefs.setString(_storageKey, jsonEncode(user.toJson())));
    Analytics.signedIn(user);
  }

  void signOut() {
    _user = null;
    notifyListeners();
    SharedPreferences.getInstance().then((prefs) => prefs.remove(_storageKey));
    Analytics.signedOut();
  }
}

final session = Session();
