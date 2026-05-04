class RegisterFaceResponseModel {
  final int code;
  final String message;
  final Data data;

  RegisterFaceResponseModel({
    required this.code,
    required this.message,
    required this.data,
  });

  factory RegisterFaceResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterFaceResponseModel(
      code: json['code'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class Data {
  final String id;
  final String employeeId;
  final String faceUrl;
  final Map<String, dynamic> extractedImageUrls;
  final bool isVerified;
  final bool isRejected;

  Data({
    required this.id,
    required this.employeeId,
    required this.faceUrl,
    required this.extractedImageUrls,
    required this.isVerified,
    required this.isRejected,

  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      employeeId: json['employee_id'],
      faceUrl: json['face_url'],
      extractedImageUrls: json['extracted_image_urls'] ?? {},
      isVerified: json['is_verified'],
      isRejected: json['is_rejected'],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_id': employeeId,
      'face_url': faceUrl,
      'extracted_image_urls': extractedImageUrls,
      'is_verified': isVerified,
      'is_rejected': isRejected,

    };
  }
}
