import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../storage/token_storage_service.dart';

class AuthGuardMiddleware extends GetMiddleware {
  final TokenStorageService _storage;

  AuthGuardMiddleware(this._storage);

  @override
  RouteSettings? redirect(String? route) {
    if (!_storage.hasToken) {
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}