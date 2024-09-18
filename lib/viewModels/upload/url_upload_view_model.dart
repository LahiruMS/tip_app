import 'package:flutter/material.dart';
import 'package:tipapp/models/upload/url_upload.dart';
import 'package:tipapp/services/upload/url_upload_service.dart';

class UploadViewModel extends ChangeNotifier {
  final UploadService _uploadService = UploadService();
  UploadResponseModel? uploadResponse;
  bool isLoading = false;

  Future<void> uploadFile(String filePath) async {
    isLoading = true;
    notifyListeners();

    uploadResponse = await _uploadService.uploadFile(filePath);

    isLoading = false;
    notifyListeners();
  }
}
