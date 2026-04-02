import 'package:flutter/material.dart';

class AppState {
  AppState._();

  static final AppState instance = AppState._();

  /// Global login state
  final ValueNotifier<bool> isLoggedIn = ValueNotifier<bool>(false);

  void login() => isLoggedIn.value = true;

  void logout() => isLoggedIn.value = false;
}
