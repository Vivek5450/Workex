class DeleteFaceResponseModel {
  final int code;
  final String message;
  final Data data;
  final Map<String, dynamic> meta;

  DeleteFaceResponseModel({
    required this.code,
    required this.message,
    required this.data,
    required this.meta,
  });

  factory DeleteFaceResponseModel.fromJson(Map<String, dynamic> json) {
    return DeleteFaceResponseModel(
      code: json['code'],
      message: json['message'],
      data: Data.fromJson(json['data']),
      meta: json['meta'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'data': data.toJson(),
      'meta': meta,
    };
  }
}

class Data {
  final String id;
  final String employeeId;
  final String faceUrl;
  final ExtractedImageUrls extractedImageUrls;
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
      extractedImageUrls: ExtractedImageUrls.fromJson(json['extracted_image_urls']),
      isVerified: json['is_verified'],
      isRejected: json['is_rejected'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_id': employeeId,
      'face_url': faceUrl,
      'extracted_image_urls': extractedImageUrls.toJson(),
      'is_verified': isVerified,
      'is_rejected': isRejected,
    };
  }
}

class ExtractedImageUrls {
  final List<String> faceUrls;
  final String resizedImageUrl;
  final String thumbnailImageUrl;

  ExtractedImageUrls({
    required this.faceUrls,
    required this.resizedImageUrl,
    required this.thumbnailImageUrl,
  });

  factory ExtractedImageUrls.fromJson(Map<String, dynamic> json) {
    return ExtractedImageUrls(
      faceUrls: List<String>.from(json['face_urls'] ?? []),
      resizedImageUrl: json['resized_image_url'] ?? '',
      thumbnailImageUrl: json['thumbnail_image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'face_urls': faceUrls,
      'resized_image_url': resizedImageUrl,
      'thumbnail_image_url': thumbnailImageUrl,
    };
  }
}
