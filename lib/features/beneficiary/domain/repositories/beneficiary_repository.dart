import '../entities/beneficiary_entity.dart';

abstract class BeneficiaryRepository {
  Future<List<Beneficiary>> getBeneficiaries();

  Future<void> addBeneficiary(Beneficiary beneficiary);

  Future<bool> isDuplicate(String accountNumber);
}
