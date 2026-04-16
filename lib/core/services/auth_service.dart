import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  AuthService._();

  static const _loggedInKey = 'auth_logged_in_v1';
  static const _userNameKey = 'auth_user_name_v1';

  static final ValueNotifier<bool> isLoggedIn = ValueNotifier(false);
  static final ValueNotifier<String> userName = ValueNotifier('');
  static List<_MockAccount>? _cachedAccounts;

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool(_loggedInKey) ?? false;
    userName.value = prefs.getString(_userNameKey) ?? '';
  }

  static Future<bool> login({
    required String name,
    required String password,
  }) async {
    final normalizedName = name.trim();
    final normalizedPassword = password.trim();
    if (normalizedName.isEmpty || normalizedPassword.isEmpty) {
      return false;
    }

    final accounts = await _loadAccounts();
    final matched = accounts.where((account) {
      return account.username.toLowerCase() == normalizedName.toLowerCase() &&
          account.password == normalizedPassword;
    }).firstOrNull;

    if (matched == null) {
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    await prefs.setString(_userNameKey, matched.displayName);

    userName.value = matched.displayName;
    isLoggedIn.value = true;
    return true;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);

    isLoggedIn.value = false;
  }

  static Future<List<_MockAccount>> _loadAccounts() async {
    if (_cachedAccounts != null) {
      return _cachedAccounts!;
    }

    final raw = await rootBundle.loadString('assets/data/mock_accounts.json');
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('mock_accounts.json must be a list of accounts');
    }

    _cachedAccounts = decoded.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each account must be an object');
      }
      return _MockAccount.fromJson(item);
    }).toList();

    return _cachedAccounts!;
  }
}

class _MockAccount {
  const _MockAccount({
    required this.username,
    required this.password,
    required this.displayName,
  });

  final String username;
  final String password;
  final String displayName;

  factory _MockAccount.fromJson(Map<String, dynamic> json) {
    final username = (json['username'] as String? ?? '').trim();
    final password = (json['password'] as String? ?? '').trim();
    final displayName = (json['displayName'] as String? ?? username).trim();
    if (username.isEmpty || password.isEmpty) {
      throw const FormatException('username/password cannot be empty');
    }

    return _MockAccount(
      username: username,
      password: password,
      displayName: displayName.isEmpty ? username : displayName,
    );
  }
}
