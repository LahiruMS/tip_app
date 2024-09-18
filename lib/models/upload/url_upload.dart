class UploadResponseModel {
  final String fileUrl;

  UploadResponseModel({required this.fileUrl});

  factory UploadResponseModel.fromJson(Map<String, dynamic> json) {
    return UploadResponseModel(
      fileUrl: json['fileUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileUrl': fileUrl,
    };
  }
}
