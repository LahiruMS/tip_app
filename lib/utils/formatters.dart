 import 'package:flutter/services.dart';

decimalPointFormatter(int places) {
  return FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,' + places.toString() + '}'));
}