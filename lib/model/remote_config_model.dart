class SettingItem {
  final String key;
  final String? title;
  final bool? isVisible;
  final String? value;
  final String? desc;
  final String? status;
  final String? endText;
  final String? imageUrl;
  final String? defaultValue;

  SettingItem({
    required this.key,
    this.title,
    this.imageUrl,
    this.isVisible,
    this.value,
    this.desc,
    this.status,
    this.endText,
    this.defaultValue,
  });

  factory SettingItem.fromJson(Map<String, dynamic> json) {
    return SettingItem(
      key: json['key'] ?? '',
      title: json['title'] ?? '',
      imageUrl: json['image_url'] ?? '',
      isVisible: json['is_visible'] ?? true,
      value: json['value'] ?? '',
      desc: json['desc'] ?? '',
      endText: json['endText'] ?? '',
      status: json['status'] ?? '',
      defaultValue: json['default_value'] ?? '',
    );
  }
}
