import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class AuthService {
  // Static list to store users for the current session
  static final List<UserModel> _users = [];

  static void signUp(UserModel user) {
    _users.add(user);
    debugPrint("User registered: ${user.email}");
  }

  static UserModel? login(String email, String password) {
    try {
      return _users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  static bool userExists(String email) {
    return _users.any((user) => user.email == email);
  }
}
