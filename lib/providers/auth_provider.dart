// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:testdashboard/model/auth_model.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  String? _token;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _error;

  // Getters
  User? get currentUser => _currentUser;
  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;
  String get userRole => _currentUser?.role ?? 'guest';
  String get userName => _currentUser?.name ?? '';
  String get userEmail => _currentUser?.email ?? '';
  String? get schoolName => _currentUser?.schoolName;

  // API Base URL - Replace with your actual API URL
  final String _baseUrl = 'https://your-api.com/api';

  // Constructor
  AuthProvider() {
    _loadStoredAuth();
  }

  // Load stored authentication data on startup
  Future<void> _loadStoredAuth() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
    
    if (_token != null) {
      final userJson = prefs.getString('user_data');
      if (userJson != null) {
        try {
          final Map<String, dynamic> userMap = json.decode(userJson);
          _currentUser = User.fromJson(userMap);
          _isAuthenticated = true;
          notifyListeners();
        } catch (e) {
          print('Error loading user data: $e');
        }
      }
    }
  }

  // Login method
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // API Call - Replace with actual API endpoint
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/login'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(LoginRequest(email: email, password: password).toJson()),
      // );

      // Mock login for demonstration
      await Future.delayed(Duration(seconds: 1));
      
      // Simulate successful login
      if (email.isNotEmpty && password.isNotEmpty) {
        _token = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
        _currentUser = User(
          id: 1,
          name: email.contains('admin') ? 'Admin User' : 'Alex Johnson',
          email: email,
          role: email.contains('admin') ? 'super_admin' : 'school_admin',
          schoolName: 'Crestwood Academy',
          schoolId: 12,
        );
        _isAuthenticated = true;
        
        // Save to shared preferences
        await _saveAuthData();
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = 'Invalid email or password';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Real API implementation (commented)
      /*
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(LoginRequest(email: email, password: password).toJson()),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final loginResponse = LoginResponse.fromJson(data);
        
        if (loginResponse.success && loginResponse.token != null) {
          _token = loginResponse.token;
          _currentUser = loginResponse.user;
          _isAuthenticated = true;
          
          await _saveAuthData();
          _isLoading = false;
          notifyListeners();
          return true;
        } else {
          _error = loginResponse.message ?? 'Login failed';
          _isLoading = false;
          notifyListeners();
          return false;
        }
      } else {
        _error = 'Server error. Please try again.';
        _isLoading = false;
        notifyListeners();
        return false;
      }
      */
      
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register new school (for SaaS onboarding)
  Future<bool> registerSchool(RegisterRequest request) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // API Call - Replace with actual API endpoint
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/register-school'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(request.toJson()),
      // );

      // Mock registration for demonstration
      await Future.delayed(Duration(seconds: 1));
      
      // Simulate successful registration
      _token = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
      _currentUser = User(
        id: DateTime.now().millisecondsSinceEpoch,
        name: request.name,
        email: request.email,
        role: 'school_admin',
        schoolName: request.schoolName,
        schoolId: DateTime.now().millisecondsSinceEpoch,
      );
      _isAuthenticated = true;
      
      await _saveAuthData();
      
      _isLoading = false;
      notifyListeners();
      return true;
      
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout method
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Optional: Call logout API
      // if (_token != null) {
      //   await http.post(
      //     Uri.parse('$_baseUrl/logout'),
      //     headers: {
      //       'Authorization': 'Bearer $_token',
      //       'Content-Type': 'application/json',
      //     },
      //   );
      // }

      // Clear local data
      _token = null;
      _currentUser = null;
      _isAuthenticated = false;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_data');
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('Logout error: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  // Save authentication data to local storage
  Future<void> _saveAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', _token!);
    await prefs.setString('user_data', json.encode(_currentUser!.toJson()));
  }

  // Check if token is valid (optional)
  Future<bool> validateToken() async {
    if (_token == null) return false;
    
    try {
      return true; // Mock validation
    } catch (e) {
      return false;
    }
  }

  // Check auth status (used by splash screen)
  Future<void> checkAuth() async {
    await _loadStoredAuth();
    if (_token != null) {
      _isAuthenticated = true;
    } else {
      _isAuthenticated = false;
    }
    notifyListeners();
  }

  // Update user profile
  Future<bool> updateProfile(Map<String, dynamic> updates) async {
    if (_token == null || _currentUser == null) return false;
    
    _isLoading = true;
    notifyListeners();
    
    try {
      // API Call to update profile
      // final response = await http.put(
      //   Uri.parse('$_baseUrl/profile'),
      //   headers: {
      //     'Authorization': 'Bearer $_token',
      //     'Content-Type': 'application/json',
      //   },
      //   body: json.encode(updates),
      // );
      
      // Mock update
      await Future.delayed(Duration(milliseconds: 500));
      
      // Update local user data
      _currentUser = User(
        id: _currentUser!.id,
        name: updates['name'] ?? _currentUser!.name,
        email: updates['email'] ?? _currentUser!.email,
        role: _currentUser!.role,
        avatar: updates['avatar'],
        schoolName: updates['school_name'] ?? _currentUser!.schoolName,
        schoolId: _currentUser!.schoolId,
      );
      
      await _saveAuthData();
      _isLoading = false;
      notifyListeners();
      return true;
      
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Change password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    if (_token == null) return false;
    
    _isLoading = true;
    notifyListeners();
    
    try {
      // API Call to change password
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/change-password'),
      //   headers: {
      //     'Authorization': 'Bearer $_token',
      //     'Content-Type': 'application/json',
      //   },
      //   body: json.encode({
      //     'current_password': currentPassword,
      //     'new_password': newPassword,
      //   }),
      // );
      
      // Mock success
      await Future.delayed(Duration(seconds: 1));
      
      _isLoading = false;
      notifyListeners();
      return true;
      
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}