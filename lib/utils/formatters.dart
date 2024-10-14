import 'package:flutter/services.dart';

TextInputFormatter decimalPointFormatter(int places) {
  return FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,' + places.toString() + '}'));
}

String removeAllHtmlTags(String htmlText) {
  RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
  return htmlText.replaceAll(exp, '');
}
