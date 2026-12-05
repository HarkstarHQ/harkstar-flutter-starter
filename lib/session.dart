import 'package:flutter/foundation.dart';

import 'analytics.dart';

class User {
  const User({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;
}

/// Stands in for your sign-in. Use your own user ids: the ones your server knows people by.
const demoUser = User(id: 'demo-user-1', name: 'Alex Demo', email: 'alex@example.com');

/// Who is signed in, in memory, so a fresh launch starts signed out. A real app restores its session
/// at launch, and calls `Analytics.signedIn` then as well.
class Session extends ChangeNotifier {
  User? _user;

  User? get user => _user;

  void signIn(User user) {
    _user = user;
    notifyListeners();
    Analytics.signedIn(user);
  }

  void signOut() {
    _user = null;
    notifyListeners();
    Analytics.signedOut();
  }
}

final session = Session();
