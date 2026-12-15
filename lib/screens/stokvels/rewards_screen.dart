import 'package:wow/models/locations/town_or_institution.dart';

import '../../controllers/stokvel_controller.dart';
import '../../models/stokvels/reward.dart';
import '/models/users/admin.dart';

import '/models/users/user.dart' as my;

import '../../models/users/abstract_user.dart';
import '../utils/globals.dart';

import 'package:flutter/material.dart';
import '../../main.dart';
import 'dart:developer' as debug;

import 'single_reward_widget.dart';

// Branch : group_resources_crud ->  view_groups
class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  _RewardsScreenState createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  StokvelController stokvelController = StokvelController.stokvelController;
  late List<Reward> allRewards;
  late Stream<List<Reward>> rewardsStream;

  @override
  void initState() {
    super.initState();

    AbstractUser? user = getCurrentlyLoggenInUser();

    if (user == null) {
      // durban central
      rewardsStream = stokvelController.readAllRewards(
        "durbancentral-r25-on-monthly-basis-from-2-2-2027@00h00",
      );
    } else if (user is Admin) {
      switch (user.townOrInstitution) {
        case TownOrInstitution.mayville:
          rewardsStream = stokvelController.readAllRewards(
            "mayville-r25-on-monthly-basis-from-2-2-2027@00h00",
          );
          break;
        default:
          rewardsStream = stokvelController.readAllRewards(
            "durbancentral-r25-on-monthly-basis-from-2-2-2027@00h00",
          );
      }
    } else {
      switch ((user as my.User).area.townOrInstitutionFK) {
        case "5":
          rewardsStream = stokvelController.readAllRewards(
            "mayville-r25-on-monthly-basis-from-2-2-2027@00h00",
          );
          break;
        default:
          rewardsStream = stokvelController.readAllRewards(
            "durbancentral-r25-on-monthly-basis-from-2-2-2027@00h00",
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Container(
    height: 300,
    decoration: BoxDecoration(
      color: MyApplication.scaffoldColor,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
    ),
    child: StreamBuilder<List<Reward>>(
      stream: rewardsStream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          allRewards = snapshot.data!;
          allRewards.sort();

          return ListView.builder(
            itemCount: allRewards.length,
            itemBuilder: ((context, index) {
              return SingleRewardWidget(reward: allRewards[index]);
            }),
          );
        } else if (snapshot.hasError) {
          // debug.log("Error Fetching Data D- ${snapshot.error}");
          return getCircularProgressBar();
        } else {
          return getCircularProgressBar();
        }
      },
    ),
  );
}
