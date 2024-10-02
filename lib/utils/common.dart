import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class CommonService {
  static final CommonService _instance = CommonService._internal();
  CommonService._internal();
  factory CommonService() {
    return _instance;
  }

  // Step 4: Public method to log errors
  void logMessage(String message) {
    if (kDebugMode) {
      print(message); // or use any logging service
    }
  }

  static Future<File> urlToFile(String imageUrl) async {
    var rng =  math.Random();
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;
    File file = File('$tempPath${rng.nextInt(100)}.png');
    http.Response response = await http.get(Uri.parse(imageUrl));
    await file.writeAsBytes(response.bodyBytes);
    return file;
  }
}