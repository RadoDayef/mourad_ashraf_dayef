class SocialModel {
  String url, icon, label;

  SocialModel({required this.url, required this.icon, required this.label});

  factory SocialModel.fromJson(Map<String, dynamic> json) {
    return SocialModel(url: json["url"], icon: json["icon"], label: json["label"]);
  }
}
