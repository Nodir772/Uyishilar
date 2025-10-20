import 'package:flutter/material.dart';

class SplashScreenProvider with ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  SplashScreenProvider() {
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(Duration(seconds: 6));
    _isLoading = false;
    notifyListeners();
  }
}
