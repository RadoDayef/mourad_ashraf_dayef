class ExperienceInfoModel {
  int value;
  String icon, title;

  ExperienceInfoModel({required this.icon, required this.title, required this.value});

  factory ExperienceInfoModel.fromJson(Map<String, dynamic> json) {
    return ExperienceInfoModel(icon: json["icon"], title: json["title"], value: json["value"]);
  }
}
