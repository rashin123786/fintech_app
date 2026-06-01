import 'dart:convert';

import '../../../../core/storage/secure_storage_service.dart';
import '../models/beneficiary_model.dart';

abstract class BeneficiaryLocalDataSource {
  Future<List<BeneficiaryModel>> getBeneficiaries();
  Future<void> addBeneficiary(BeneficiaryModel beneficiary);
}

class BeneficiaryLocalDataSourceImpl implements BeneficiaryLocalDataSource {
  final SecureStorageService storage;

  BeneficiaryLocalDataSourceImpl(this.storage);

  @override
  Future<List<BeneficiaryModel>> getBeneficiaries() async {
    final data = await storage.getBeneficiaries();

    if (data == null) return [];

    final decoded = jsonDecode(data) as List;

    return decoded.map((e) => BeneficiaryModel.fromJson(e)).toList();
  }

  @override
  Future<void> addBeneficiary(BeneficiaryModel beneficiary) async {
    final list = await getBeneficiaries();

    list.add(beneficiary);

    final jsonList = list.map((e) => e.toJson()).toList();
    await storage.saveBeneficiaries(jsonEncode(jsonList));
  }
}
