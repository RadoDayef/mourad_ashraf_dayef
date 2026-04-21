import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mourad_ashraf_dayef/core/network/response_result.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/profile_model.dart';

class HomeRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<ResponseResult<ProfileModel>> getProfile() async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> profileDoc = await _firestore.collection("profile").doc("profile").get();
      Map<String, dynamic> profileMap = profileDoc.data()!;
      return ResponseResult.success(ProfileModel.fromJson(profileMap));
    } catch (exception) {
      return ResponseResult.failure(exception.toString());
    }
  }
}
