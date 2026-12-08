import '/models/locations/supported_town_or_institution.dart';

enum StokvelType { daily, weekly, monthly }

class Stokvel {
  String stokvelId;
  StokvelType stokvelType;
  double playingAmount;
  SupportedTownOrInstitution supportedTownOrInstitution;
  double nextStakeAmount;
  int numberOfNextPayouts;
  DateTime? createdOn;

  Stokvel({
    required this.stokvelId,
    required this.stokvelType,
    required this.playingAmount,
    required this.supportedTownOrInstitution,
    required this.nextStakeAmount,
    required this.numberOfNextPayouts,
    this.createdOn,
  });

  String stokvelTypeAsString() {
    switch (stokvelType) {
      case StokvelType.daily:
        return 'Daily';
      case StokvelType.weekly:
        return 'Weekly';
      default:
        return 'Monthly';
    }
  }

  static StokvelType stokvelTypeAsEnum(String stokvelType) {
    switch (stokvelType) {
      case 'Daily':
        return StokvelType.daily;
      case 'Weekly':
        return StokvelType.weekly;
      default:
        return StokvelType.monthly;
    }
  }

  Map<String, dynamic> toJson() => {
    'stokvelId': stokvelId,
    'stokvelType': stokvelTypeAsString(),
    'playingAmount': playingAmount,
    'supportedTownOrInstitution': supportedTownOrInstitution.toJson(),
    'nextStakeAmount': nextStakeAmount,
    'numberOfNextPayouts': numberOfNextPayouts,
    'createdOn': createdOn == null
        ? null
        : {
            'year': createdOn!.year,
            'month': createdOn!.month,
            'day': createdOn!.day,
            'hour': createdOn!.hour,
            'minute': createdOn!.minute,
          },
  };

  factory Stokvel.fromJson(dynamic json) => Stokvel(
    stokvelId: json['stokvelId'],
    stokvelType: stokvelTypeAsEnum(json['stokvelType']),
    playingAmount: json['playingAmount'],
    supportedTownOrInstitution: SupportedTownOrInstitution.fromJson(
      json['supportedTownOrInstitution'],
    ),
    nextStakeAmount: json['nextStakeAmount'],
    numberOfNextPayouts: json['numberOfNextPayouts'],
    createdOn: DateTime(
      json['createdOn']['year'],
      json['createdOn']['month'],
      json['createdOn']['day'],
      json['createdOn']['hour'],
      json['createdOn']['minute'],
    ),
  );
}
