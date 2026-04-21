import 'package:mourad_ashraf_dayef/features/home/data/models/experience_info_model.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/img_model.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/social_model.dart';

class ProfileModel {
  ImgModel img;
  List<SocialModel> socials;
  String cv, name, intro, about;
  List<ExperienceInfoModel> experienceInfo;

  ProfileModel({required this.cv, required this.img, required this.name, required this.intro, required this.about, required this.socials, required this.experienceInfo});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      cv: json["cv"],
      name: json["name"],
      intro: json["intro"],
      about: json["about"],
      img: ImgModel.fromJson(json["img"]),
      socials: (json["socials"] as List).map((social) => SocialModel.fromJson(social)).toList(),
      experienceInfo: (json["experience_info"] as List).map((info) => ExperienceInfoModel.fromJson(info)).toList(),
    );
  }
}
