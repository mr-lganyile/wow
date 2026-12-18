import '/models/competitions/voucher_type.dart';
import '/models/converter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ActivationRequest implements Comparable<ActivationRequest> {
  String activationRequestId;
  VoucherType voucherType;
  DateTime? requestDate;
  String? groupFK;
  String groupPhoneNumber;
  String? groupCreatorImageURL;
  String voucher;
  bool? isApproved;
  bool isChecked;
  String? approvedByAdminUserId;
  Timestamp? requestDateTimestamp;
  String? moneyCollectorFK;

  ActivationRequest({
    required this.activationRequestId,
    this.moneyCollectorFK,
    this.approvedByAdminUserId,
    required this.voucherType,
    this.requestDate,
    this.requestDateTimestamp,
    this.groupFK,
    required this.groupPhoneNumber,
    this.groupCreatorImageURL,
    required this.voucher,
    this.isChecked = false,
    this.isApproved,
  });

  Map<String, dynamic> toJson() => {
    'activationRequestId': activationRequestId,
    'moneyCollectorFK': moneyCollectorFK,
    'approvedByAdminUserId': approvedByAdminUserId,
    'voucherType': Converter.toVoucherAsString(voucherType),
    'requestDateTimestamp': requestDateTimestamp,
    'requestDate': requestDate == null
        ? null
        : {
            'year': requestDate!.year,
            'month': requestDate!.month,
            'day': requestDate!.day,
            'hour': requestDate!.hour,
            'minute': requestDate!.minute,
            'second': requestDate!.second,
          },
    'isChecked': isChecked,
    'isApproved': isApproved,
    'groupFK': groupFK,
    'groupPhoneNumber': groupPhoneNumber,
    'groupCreatorImageURL': groupCreatorImageURL,
    'voucher': voucher,
  };

  void setIsApproved(isApproved) {
    this.isApproved = isApproved;
  }

  factory ActivationRequest.fromJson(dynamic json) {
    return ActivationRequest(
      activationRequestId: json['activationRequestId'],
      moneyCollectorFK: json['moneyCollectorFK'],
      approvedByAdminUserId: json['approvedByAdminUserId'],
      voucherType: Converter.toVoucherType(json['voucherType']),
      requestDate: json['requestDate'] != null
          ? DateTime(
              json['requestDate']['year'] is int == false ||
                      json['requestDate']['year'] < 0
                  ? 0
                  : json['requestDate']['year'],
              json['requestDate']['month'] is int == false ||
                      json['requestDate']['month'] < 0
                  ? 1
                  : json['requestDate']['month'],
              json['requestDate']['day'] is int == false ||
                      json['requestDate']['day'] < 0
                  ? 1
                  : json['requestDate']['day'],
              json['requestDate']['hour'] is int == false ||
                      json['requestDate']['hour'] < 0
                  ? 1
                  : json['requestDate']['hour'],
              json['requestDate']['minute'] is int == false ||
                      json['requestDate']['minute'] < 0
                  ? 0
                  : json['requestDate']['minute'],
              json['requestDate']['second'] is int == false ||
                      json['requestDate']['second'] < 0
                  ? 0
                  : json['requestDate']['second'],
            )
          : null,
      requestDateTimestamp: json['requestDateTimestamp'],
      isChecked: json['isChecked'],
      isApproved: json['isApproved'],
      groupFK: json['groupFK'],
      groupPhoneNumber: json['groupPhoneNumber'],
      groupCreatorImageURL: json['groupCreatorImageURL'],
      voucher: json['voucher'],
    );
  }

  @override
  int compareTo(ActivationRequest other) {
    /*if (requestDate != null && other.requestDate != null) {
      return requestDate!.compareTo(other.requestDate!);
    } */

    return groupCreatorImageURL!.compareTo(other.groupCreatorImageURL!);
  }
}
