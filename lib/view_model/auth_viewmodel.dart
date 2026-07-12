import 'package:flutter/material.dart';
import 'package:medicalll/model/doctor_model.dart';


class AuthViewModel extends ChangeNotifier {
  DoctorModel? _currentDoctor;
  bool _isLoading = false;

  DoctorModel? get currentDoctor => _currentDoctor;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1200));

    if (email.contains('@') && password.length >= 6) {
      _currentDoctor = DoctorModel(email: email, token: "jwt_mock_token_12345");
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _currentDoctor = null;
    notifyListeners();
  }
}