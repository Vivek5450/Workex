class Data {
  bool? isNew;
  String? token;

  Data({this.isNew, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    isNew = json['is_new'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['is_new'] = this.isNew;
    data['token'] = this.token;
    return data;
  }
}