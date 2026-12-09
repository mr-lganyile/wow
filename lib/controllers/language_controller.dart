import '/models/languages/zulu.dart';
import 'package:get/get.dart';

import '../models/languages/english.dart';
import '../models/languages/language.dart';
import '../models/locations/town_or_institution.dart';

import '/controllers/top_controller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class LanguageController extends TopController {
  static LanguageController languageController = Get.find();

  LanguageController({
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
  Rx<Language> _language = Rx(Zulu());
  Language get language => _language.value;

  void setLanguage(TownOrInstitution townOrInstitution) {
    if (townOrInstitution == TownOrInstitution.durbanCentral) {
      _language = Rx(Zulu());
    } else {
      _language = Rx(English());
    }
  }
}
