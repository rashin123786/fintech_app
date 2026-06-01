import '../entities/beneficiary_entity.dart';
import '../repositories/beneficiary_repository.dart';

class BeneficiaryUseCase {
  final BeneficiaryRepository repository;

  BeneficiaryUseCase(this.repository);

  Future<bool> checkDuplicateUseCase(String accountNumber) {
    return repository.isDuplicate(accountNumber);
  }

  Future<void> addBeneficiary(Beneficiary baneficiary) {
    return repository.addBeneficiary(baneficiary);
  }

  Future<List<Beneficiary>> getBeneficiaries() {
    return repository.getBeneficiaries();
  }
}
