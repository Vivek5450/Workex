class StaffHomePageSummaryResponseModel {
  dynamic code;
  String? message;
  Data? data;

  StaffHomePageSummaryResponseModel({this.code, this.message, this.data});

  StaffHomePageSummaryResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  bool? hasUploadedDocuments;
  MyEarnings? myEarnings;
  dynamic feedDeleteFromCount;
  dynamic feedDeleteEveryHour;

  Data(
      {this.hasUploadedDocuments,
        this.myEarnings,
        this.feedDeleteFromCount,
        this.feedDeleteEveryHour});

  Data.fromJson(Map<String, dynamic> json) {
    hasUploadedDocuments = json['has_uploaded_documents'];
    myEarnings = json['my_earnings'] != null
        ? MyEarnings.fromJson(json['my_earnings'])
        : null;
    feedDeleteFromCount = json['feed_delete_from_count'];
    feedDeleteEveryHour = json['feed_delete_every_hour'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['has_uploaded_documents'] = hasUploadedDocuments;
    if (myEarnings != null) {
      data['my_earnings'] = myEarnings!.toJson();
    }
    data['feed_delete_from_count'] = feedDeleteFromCount;
    data['feed_delete_every_hour'] = feedDeleteEveryHour;
    return data;
  }
}

class MyEarnings {
  bool? showMyEarnings;
  String? title;
  String? desc;
  String? amountTitle;
  dynamic amount;

  MyEarnings(
      {this.showMyEarnings,
        this.title,
        this.desc,
        this.amountTitle,
        this.amount});

  MyEarnings.fromJson(Map<String, dynamic> json) {
    showMyEarnings = json['show_my_earnings'];
    title = json['title'];
    desc = json['desc'];
    amountTitle = json['amount_title'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['show_my_earnings'] = showMyEarnings;
    data['title'] = title;
    data['desc'] = desc;
    data['amount_title'] = amountTitle;
    data['amount'] = amount;
    return data;
  }
}