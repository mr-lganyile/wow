import '../converter.dart';
import '../locations/town_or_institution.dart';
import 'abstract_user.dart';

enum AdminType {
  moneyCollector,
  contributor,
  groupRegistery,
  groupRegisteryAndmoneyCollector,
}

class Admin extends AbstractUser {
  bool isSuperior;
  String key;
  bool isFemale;
  TownOrInstitution townOrInstitution;
  bool isBlocked;
  DateTime joinedOn;
  AdminType adminType;

  Admin({
    required userId,
    this.adminType = AdminType.contributor,
    required phoneNumber,
    required this.joinedOn,
    this.townOrInstitution = TownOrInstitution.durbanCentral,
    required profileImageURL,
    required this.isFemale,
    required this.isSuperior,
    required password,
    this.isBlocked = false,
    required this.key,
  }) : super(
         userId: userId,
         phoneNumber: phoneNumber,
         profileImageURL: profileImageURL,
         password: password,
       );

  @override
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = super.toJson();

    map.addAll({
      'adminType': Converter.toAdminTypeAsString(adminType),
      'joinedOn': {
        'year': joinedOn.year,
        'month': joinedOn.month,
        'day': joinedOn.day,
      },
      'isSuperior': isSuperior,
      'key': key,
      'isBlocked': isBlocked,
      'isFemale': isFemale,
      'townOrInstitution': Converter.townOrInstitutionAsString(
        townOrInstitution,
      ),
    });

    return map;
  }

  factory Admin.fromJson(dynamic json) => Admin(
    userId: json['userId'],
    adminType: Converter.toAdminType(json['adminType']),
    joinedOn: DateTime(
      json['joinedOn']['year'] is int == false || json['joinedOn']['year'] < 0
          ? 0
          : json['joinedOn']['year'],
      json['joinedOn']['month'] is int == false || json['joinedOn']['month'] < 0
          ? 0
          : json['joinedOn']['month'],
      json['joinedOn']['day'] is int == false || json['joinedOn']['day'] < 0
          ? 0
          : json['joinedOn']['day'],
    ),
    phoneNumber: json['phoneNumber'],
    townOrInstitution: Converter.toTownOrInstitution(json['townOrInstitution']),
    profileImageURL: json['profileImageURL'],
    isFemale: json['isFemale'],
    isSuperior: json['isSuperior'],
    password: json['password'],
    isBlocked: json['isBlocked'],
    key: json['key'],
  );
}
