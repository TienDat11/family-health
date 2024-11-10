import 'dart:async';

import 'package:flutter/services.dart';

class AppFlavorConfig {
  static final AppFlavorConfig _instance = AppFlavorConfig._internal();
  final channel = const MethodChannel('com.hifive.flavor/app_flavor_config');

  String? _flavor;
  String? get flavor => _flavor;

  factory AppFlavorConfig() {
    return _instance;
  }

  AppFlavorConfig._internal();

  Future<void> initialize() async {
    _flavor = await channel.invokeMethod<String>('getCurrentFlavor');
  }
}
