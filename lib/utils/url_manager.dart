import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import '../config/fixed_url.dart';

class UrlManager {
  static const String _baseUrlKey = 'base_url';
  
  // Get the configured base URL
  static Future<String> getBaseUrl() async {
    return kFixedBaseUrl;
  }
  
  // Set the base URL with normalization
  static Future<bool> setBaseUrl(String url) async {
    return true;
  }
  
  // Clear the base URL
  static Future<bool> clearBaseUrl() async {
    return true;
  }

  // Get API URL
  static Future<String> getApiUrl() async {
    final baseUrl = await getBaseUrl();
    return '$baseUrl/api';
  }

  // Get site URL
  static Future<String> getSiteUrl() async {
    return await getBaseUrl();
  }

  // Get site asset URL
  static Future<String> getSiteAsset(String assetPath) async {
    final baseUrl = await getBaseUrl();
    return '$baseUrl/uploads/$assetPath';
  }
}