import 'dart:developer' as debug;

import '../locations/supported_area.dart';
import '../locations/supported_town_or_institution.dart';

// Collection Name /won_prices_summaries/wonPriceSummaryId
// Branch : won_price_summary_resources_crud -> create_won_price_summary_front_end
class WonPriceSummary implements Comparable<WonPriceSummary> {
  String wonPriceSummaryId; // Same as the storeDrawId & competitionId

  String hostingAreaFK;
  String hostingAreaImageURL;
  String hostName;
  SupportedTownOrInstitution townOrInstitution;
  SupportedArea groupArea;
  String? groupSpecificArea;
  String pickUpSpot;
  String wonGroupId;

  String wonGrandPriceImageURL;
  String groupCreatorPhoneNumber;
  String groupCreatorUsername;
  String groupCreatorImageURL;
  String groupName;
  List<String> groupMembers;

  String grandPriceDescription;

  DateTime wonDate;

  // storeSection exist in the createwonpricesummary cloud function but not here.

  WonPriceSummary({
    required this.wonGroupId,
    required this.wonPriceSummaryId,
    required this.hostingAreaFK,
    required this.hostingAreaImageURL,
    required this.hostName,
    required this.groupArea,
    required this.townOrInstitution,
    required this.pickUpSpot,
    required this.groupCreatorPhoneNumber,
    required this.groupCreatorUsername,
    required this.groupCreatorImageURL,
    required this.groupName,
    required this.groupMembers,
    required this.grandPriceDescription,
    required this.wonGrandPriceImageURL,
    required this.wonDate,
    this.groupSpecificArea,
  });

  factory WonPriceSummary.fromJson(dynamic json) {
    debug.log(json['wonDate'].toString());
    return WonPriceSummary(
      wonGroupId: json['wonGroupId'], // wonGroupId
      wonPriceSummaryId: json['wonPriceSummaryId'], // wonPriceSummaryId
      hostingAreaFK: json['hostingAreaFK'], // hostingAreaFK
      hostingAreaImageURL: json['hostingAreaImageURL'], // hostingAreaImageURL
      hostName: json['hostName'], // hostName
      pickUpSpot: json['pickUpSpot'], // pickUpSpot
      groupCreatorPhoneNumber:
          json['groupCreatorPhoneNumber'], // groupCreatorPhoneNumber
      groupCreatorImageURL:
          json['groupCreatorImageURL'], // groupCreatorImageURL
      groupCreatorUsername:
          json['groupCreatorUsername'], // groupCreatorUsername
      groupName: json['groupName'], // groupName
      groupArea: SupportedArea.fromJson(json['groupArea']), // groupArea
      townOrInstitution: SupportedTownOrInstitution.fromJson(
        json['groupTownOrInstitution'],
      ), // groupTownOrInstitution
      groupMembers: getGroupMembers(json['groupMembers']), // groupMembers
      grandPriceDescription:
          json['grandPriceDescription'], // grandPriceDescription
      wonGrandPriceImageURL:
          json['wonGrandPriceImageURL'], // wonGrandPriceImageURL
      wonDate: DateTime(
        json['wonDate']['year'] is int == false || json['wonDate']['year'] < 0
            ? 0
            : json['wonDate']['year'],
        json['wonDate']['month'] is int == false || json['wonDate']['month'] < 0
            ? 1
            : json['wonDate']['month'],
        json['wonDate']['day'] is int == false || json['wonDate']['day'] < 0
            ? 1
            : json['wonDate']['day'],
        json['wonDate']['hour'] is int == false || json['wonDate']['hour'] < 0
            ? 12
            : json['wonDate']['hour'],
        json['wonDate']['minute'] is int == false ||
                json['wonDate']['minute'] < 0
            ? 0
            : json['wonDate']['minute'],
      ), // wonDate
      groupSpecificArea:
          // ignore: prefer_if_null_operators
          json['groupSpecificArea'] == null
          ? null
          : json['groupSpecificArea'], // groupSpecificArea
    );
  }

  @override
  int compareTo(WonPriceSummary other) {
    return other.wonDate.compareTo(wonDate);
  }
}

List<String> getGroupMembers(List<dynamic> groupMembers) {
  List<String> members = [];

  for (int i = 0; i < groupMembers.length; i++) {
    members.add(groupMembers[i] as String);
  }

  return members;
}
