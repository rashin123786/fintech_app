import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/repositories/beneficiary_repository.dart';
import '../datasources/beneficiary_local_datasource.dart';
import '../models/beneficiary_model.dart';

class BeneficiaryRepositoryImpl implements BeneficiaryRepository {
  final BeneficiaryLocalDataSource datasource;

  BeneficiaryRepositoryImpl(this.datasource);

  @override
  Future<bool> isDuplicate(String accountNumber) async {
    final list = await datasource.getBeneficiaries();

    return list.any((e) => e.accountNumber == accountNumber);
  }

  @override
  Future<void> addBeneficiary(Beneficiary beneficiary) async {
    final beneficiaryModel = BeneficiaryModel(
      nickname: beneficiary.nickname,
      bankName: beneficiary.bankName,
      country: beneficiary.country,
      accountNumber: beneficiary.accountNumber,
      recentTransfer: beneficiary.recentTransfer,
    );

    await datasource.addBeneficiary(beneficiaryModel);
  }

  @override
  Future<List<Beneficiary>> getBeneficiaries() async {
    return await datasource.getBeneficiaries();
  }
}
