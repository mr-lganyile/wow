import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '/controllers/top_controller.dart';

class SharedResourcesController extends TopController {
  SharedResourcesController({
    required FirebaseFirestore firestore,
    required FirebaseFunctions functions,
    required Reference storage,
    required FirebaseAuth auth,
  }) : super(
         firestore: firestore,
         functions: functions,
         storage: storage,
         auth: auth,
       );

  // ignore: prefer_final_fields
  Rx<bool> _showProgressBar = Rx(false);
  bool get showProgressBar => _showProgressBar.value;

  // ignore: prefer_final_fields
  Rx<bool> _showLoginProgressBar = Rx(false);
  bool get showLoginProgressBar => _showLoginProgressBar.value;

  // ignore: prefer_final_fields
  Rx<bool> _showSigninProgressBar = Rx(false);
  bool get showSigninProgressBar => _showSigninProgressBar.value;

  // ignore: prefer_final_fields
  Rx<bool> _showPhoneVerificationProgressBar = Rx(false);
  bool get showPhoneVerificationProgressBar =>
      _showPhoneVerificationProgressBar.value;

  // ignore: prefer_final_fields
  Rx<bool> _showPasswordVerificationProgressBar = Rx(false);
  bool get showPasswordVerificationProgressBar =>
      _showPasswordVerificationProgressBar.value;

  // ignore: prefer_final_fields
  Rx<bool> _isLeaderValidated = Rx(false);
  bool get isLeaderValidated => _isLeaderValidated.value;

  static SharedResourcesController sharedResourcesController = Get.find();

  void setShowProgressBar(bool showProgressBar) {
    _showProgressBar = Rx(showProgressBar);
    update();
  }

  void setShowLoginProgressBar(bool showProgressBar) {
    _showLoginProgressBar = Rx(showProgressBar);
    update();
  }

  void setShowSigninProgressBar(bool showProgressBar) {
    _showSigninProgressBar = Rx(showProgressBar);
    update();
  }

  void setShowPhoneVerificationProgressBar(bool showProgressBar) {
    _showPhoneVerificationProgressBar = Rx(showProgressBar);
    update();
  }

  void setShowPasswordVerificationProgressBar(bool showProgressBar) {
    _showPasswordVerificationProgressBar = Rx(showProgressBar);
    update();
  }

  void setIsLeaderValidated(bool isLeaderValidated) {
    _isLeaderValidated = Rx(isLeaderValidated);
    update();
  }
}
