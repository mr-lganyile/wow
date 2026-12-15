import 'package:get/get.dart';

import '../models/stokvels/reward.dart';
import '../models/stokvels/stokvel.dart';
import '/controllers/top_controller.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class StokvelController extends TopController {
  static StokvelController stokvelController = Get.find();

  StokvelController({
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

  Stream<List<Reward>> readAllRewards(String stokvelId) => FirebaseFirestore
      .instance
      .collection('stokvels')
      .doc(stokvelId)
      .collection('rewards')
      .snapshots()
      .map((rewardsSnapshot) {
        List<Reward> list = rewardsSnapshot.docs.map((rewardDoc) {
          Reward reward = Reward.fromJson(rewardDoc.data());
          return reward;
        }).toList();
        list.sort();
        return list;
      });
}
