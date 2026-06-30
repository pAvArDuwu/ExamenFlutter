import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api_service.dart';


class AuthProvider with ChangeNotifier{
  final ApiService _apiService = ApiService();
  bool _isAuthenticated = false;
  Map <String, dynamic>? _user;
  String? _error;
  bool _isChecking = true;

  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get user =>_user;
  String? get error => _error;
  bool get isChecking => _isChecking;

  Future<bool> login(String email, String password) async {
    _error = null;
    notifyListeners();
    try {
      final response = await _apiService.post('login', {
        'email': email,
        'password': password,
      });

      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        if (data['token'] != null) {
          await _apiService.saveToken(data['token']);
          _user = data['user'];
          _isAuthenticated = true;
          notifyListeners();
          return true;
        } else {
          _error = 'Token no recibido del servidor';
          return false;
        }
      } else {
        _error = data['message'] ?? 'Credenciales incorrectas';
        _isAuthenticated = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Error de conexión';
      debugPrint('Error Login: $e');
      notifyListeners();
      return false;
    }
  }
      Future<void> logout() async {
          try {
            await _apiService.post('logout', {});
          } catch (e) {
              debugPrint('Error en logout: $e');
          }
          await _apiService.deleteToken();
          _isAuthenticated = false;
          _user = null;
          notifyListeners();
      }
  Future<void> checkAuthStatus() async {
      _isChecking = true;
      notifyListeners();

      String? token = await _apiService.getToken();
      if (token != null) {
      try {
             final response = await _apiService.get('user');
      if (response.statusCode == 200) {
            _user = jsonDecode(response.body);
            _isAuthenticated = true;
      } else {
      await _apiService.deleteToken();
          _isAuthenticated = false;
      }
      } catch (e) {
            _isAuthenticated = false;
      }
      } else {
          _isAuthenticated = false;
      }

          _isChecking = false;
          notifyListeners();
      }
  }
