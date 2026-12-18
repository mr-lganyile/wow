class RecruitmentHistory {
  String historyId;
  String adminPhoneNumber;
  String action;
  bool isRefresh;
  DateTime? dateCreated;

  RecruitmentHistory({
    required this.adminPhoneNumber,
    required this.historyId,
    this.isRefresh = false,
    this.dateCreated,
    required this.action,
  });

  Map<String, dynamic> toJson() => {
    'historyId': historyId,
    'adminPhoneNumber': adminPhoneNumber,
    'action': action,
    'isRefresh': isRefresh,
    'dateCreated': null,
  };

  factory RecruitmentHistory.fromJson(dynamic json) => RecruitmentHistory(
    adminPhoneNumber: json['adminPhoneNumber'],
    historyId: json['historyId'],
    isRefresh: json['isRefresh'],
    dateCreated: DateTime(
      json['year'] is int == false || json['year'] < 0 ? 0 : json['year'],
      json['month'] is int == false || json['month'] < 0 ? 1 : json['month'],
      json['day'] is int == false || json['day'] < 0 ? 1 : json['day'],
      json['hour'] is int == false || json['hour'] < 0 ? 12 : json['hour'],
      json['minute'] is int == false || json['minute'] < 0 ? 0 : json['minute'],
    ),
    action: json['action'],
  );
}
