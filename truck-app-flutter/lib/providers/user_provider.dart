import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class UserProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool _isLoading = true;
  String _userType = 'client'; // default
  bool _isVerified = false;
  Map<String, dynamic>? _userData;

  bool get isLoading => _isLoading;
  String get userType => _userType;
  // TODO: Remove override below when real verification is enforced
  bool get isVerified => true; // TEMP: bypass verification gate — real value: _isVerified
  bool get isDriver => _userType == 'driver';
  Map<String, dynamic>? get userData => _userData;

  UserProvider() {
    _init();
  }

  void _init() {
    // Listen to auth state changes
    _authService.authStateChanges.listen((User? user) async {
      _isLoading = true;
      notifyListeners();

      if (user != null) {
        // User is logged in, fetch their profile from Firestore
        final profile = await _authService.getUserProfile(user.uid);
        if (profile != null) {
          _userData = profile;
          _userType = profile['userType'] ?? 'client';
          _isVerified = profile['isVerified'] ?? false;
        } else {
          _userData = null;
          _isVerified = false;
        }
      } else {
        // User is logged out
        _userData = null;
        _isVerified = false;
      }

      _isLoading = false;
      notifyListeners();
    });
  }

  // Still allow manually setting userType during signup before profile is created
  void setUserType(String type) {
    _userType = type;
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    final user = _authService.currentUser;
    if (user != null) {
      final profile = await _authService.getUserProfile(user.uid);
      if (profile != null) {
        _userData = profile;
        _userType = profile['userType'] ?? 'client';
        _isVerified = profile['isVerified'] ?? false;
        notifyListeners();
      }
    }
  }
}
