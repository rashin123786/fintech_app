import '../../domain/entities/beneficiary_entity.dart';

class BeneficiaryModel extends Beneficiary {
  BeneficiaryModel({
    required super.nickname,
    required super.bankName,
    required super.country,
    required super.accountNumber,
    required super.recentTransfer,
  });

  factory BeneficiaryModel.fromJson(Map<String, dynamic> json) {
    return BeneficiaryModel(
      nickname: json['nickname'],
      bankName: json['bankName'],
      country: json['country'],
      accountNumber: json['accountNumber'],
      recentTransfer: json['recentTransfer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nickname": nickname,
      "bankName": bankName,
      "country": country,
      "accountNumber": accountNumber,
      "recentTransfer": recentTransfer,
    };
  }
}
