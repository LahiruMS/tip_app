import 'package:flutter/material.dart';

const FIREBASE_TOKEN = "firebaseToken";
const TOKEN = "token";
class AppGlobal {
  AppGlobal._();
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}