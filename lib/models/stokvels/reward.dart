import '/models/locations/supported_area.dart';

class Reward {
  String rewardId;
  String stokvelFK;
  DateTime? dateObtained;
  double amounthWorth;
  String? winnerDemandDescription;
  String winnerUsername;
  String winnerImageURL;
  SupportedArea? winnerSupportedArea;
  String? proofOfPayment;

  String? testimony1VideoURL;
  String? testimony2ImageURL;
  String? testimony3ImageURL;
  String? testimony4ImageURL;
  String? testimony5ImageURL;

  Reward({
    required this.rewardId,
    required this.stokvelFK,
    this.dateObtained,
    required this.amounthWorth,
    this.winnerDemandDescription,
    required this.winnerUsername,
    required this.winnerImageURL,
    required this.winnerSupportedArea,
    this.proofOfPayment,
    this.testimony1VideoURL,
    this.testimony2ImageURL,
    this.testimony3ImageURL,
    this.testimony4ImageURL,
    this.testimony5ImageURL,
  });

  Map<String, dynamic> toJson() => {
    'rewardId': rewardId,
    'stokvelFK': stokvelFK,
    'dateObtained': dateObtained == null
        ? null
        : {
            'year': dateObtained!.year,
            'month': dateObtained!.month,
            'day': dateObtained!.day,
            'hour': dateObtained!.hour,
            'minute': dateObtained!.minute,
          },
    'amounthWorth': amounthWorth,
    'winnerDemandDescription': winnerDemandDescription,
    'winnerUsername': winnerUsername,
    'winnerImageURL': winnerImageURL,
    'winnerSupportedArea': winnerSupportedArea!.toJson(),
    'proofOfPayment': proofOfPayment,
    'testimony1VideoURL': testimony1VideoURL,
    'testimony2ImageURL': testimony2ImageURL,
    'testimony3ImageURL': testimony3ImageURL,
    'testimony4ImageURL': testimony4ImageURL,
    'testimony5ImageURL': testimony5ImageURL,
  };

  factory Reward.fromJson(dynamic json) => Reward(
    rewardId: json['rewardId'],
    stokvelFK: json['stokvelFK'],
    dateObtained: DateTime(
      json['dateObtained']['year'],
      json['dateObtained']['month'],
      json['dateObtained']['day'],
      json['dateObtained']['hour'],
      json['dateObtained']['minute'],
    ),
    amounthWorth: json['amounthWorth'],
    winnerDemandDescription: json['winnerDemandDescription'],
    winnerUsername: json['winnerUsername'],
    winnerImageURL: json['winnerImageURL'],
    winnerSupportedArea: SupportedArea.fromJson(json['winnerSupportedArea']),
    proofOfPayment: json['proofOfPayment'],
    testimony1VideoURL: json['testimony1VideoURL'],
    testimony2ImageURL: json['testimony2ImageURL'],
    testimony3ImageURL: json['testimony3ImageURL'],
    testimony4ImageURL: json['testimony4ImageURL'],
    testimony5ImageURL: json['testimony5ImageURL'],
  );
}
