class FaceListResponseModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  FaceListResponseModel({this.code, this.message, this.data, this.meta});

  FaceListResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? employeeId;
  String? faceUrl;
  ExtractedImageUrls? extractedImageUrls;
  bool? isVerified;
  bool? isRejected;

  Data(
      {this.id,
      this.employeeId,
      this.faceUrl,
      this.extractedImageUrls,
      this.isVerified,
      this.isRejected});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    faceUrl = json['face_url'];
    extractedImageUrls = json['extracted_image_urls'] != null
        ? ExtractedImageUrls.fromJson(json['extracted_image_urls'])
        : null;
    isVerified = json['is_verified'];
    isRejected = json['is_rejected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['employee_id'] = employeeId;
    data['face_url'] = faceUrl;
    if (extractedImageUrls != null) {
      data['extracted_image_urls'] = extractedImageUrls!.toJson();
    }
    data['is_verified'] = isVerified;
    data['is_rejected'] = isRejected;
    return data;
  }


  // Added methods below
  bool isVerifiedStatus() {
    return isVerified ?? false;
  }

  bool isRejectedStatus() {
    return isRejected ?? false;
  }

  bool isUnderVerification() {
    return !isVerifiedStatus() && !isRejectedStatus();
  }

}

class ExtractedImageUrls {
  List<String>? faceUrls;
  String? resizedImageUrl;
  String? thumbnailImageUrl;

  ExtractedImageUrls({
    this.faceUrls,
    this.resizedImageUrl,
    this.thumbnailImageUrl,
  });

  ExtractedImageUrls.fromJson(Map<String, dynamic> json) {
    faceUrls = (json['face_urls'] as List?)?.map((e) => e.toString()).toList();
    resizedImageUrl = json['resized_image_url'];
    thumbnailImageUrl = json['thumbnail_image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (faceUrls != null) data['face_urls'] = faceUrls;
    data['resized_image_url'] = resizedImageUrl;
    data['thumbnail_image_url'] = thumbnailImageUrl;
    return data;
  }
}


class Meta {
  int? totalCount;
  int? verifiedCount;
  int? rejectedCount;
  int? pendingVerification;
  int? minimumRegisteredFaceRequired;

  Meta(
      {this.totalCount,
      this.verifiedCount,
      this.rejectedCount,
      this.pendingVerification,
      this.minimumRegisteredFaceRequired});

  Meta.fromJson(Map<String, dynamic> json) {
    totalCount = json['total_count'];
    verifiedCount = json['verified_count'];
    rejectedCount = json['rejected_count'];
    pendingVerification = json['pending_verification'];
    minimumRegisteredFaceRequired = json['minimum_registered_face_required'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_count'] = totalCount;
    data['verified_count'] = verifiedCount;
    data['rejected_count'] = rejectedCount;
    data['pending_verification'] = pendingVerification;
    data['minimum_registered_face_required'] = minimumRegisteredFaceRequired;
    return data;
  }
}
