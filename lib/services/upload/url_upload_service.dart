import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/upload/url_upload.dart';

class UploadService {
  Future<UploadResponseModel?> uploadFile(String filePath) async {
    const String _baseUrl = EndPoints.baseUrl;

    var request =
        http.MultipartRequest('POST', Uri.parse('$_baseUrl/api/upload'));
    request.files.add(await http.MultipartFile.fromPath('file', filePath));

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      var responseData = await response.stream.bytesToString();
      var json = jsonDecode(responseData);
      return UploadResponseModel.fromJson(json);
    } else {
      if (kDebugMode) {
        print('Failed to upload file: ${response.reasonPhrase}');
      }
      return null;
    }
  }
}
