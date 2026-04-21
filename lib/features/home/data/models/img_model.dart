class ImgModel {
  String mobile, desktop;

  ImgModel({required this.mobile, required this.desktop});

  factory ImgModel.fromJson(Map<String, dynamic> json) {
    return ImgModel(mobile: json["mobile"], desktop: json["desktop"]);
  }
}
