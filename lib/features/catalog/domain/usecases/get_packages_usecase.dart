import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/catering_package.dart';
import '../repositories/i_catalog_repository.dart';

class GetPackagesUseCase implements UseCase<List<CateringPackage>, NoParams> {
  final ICatalogRepository repository;

  GetPackagesUseCase(this.repository);

  @override
  Future<Either<Failure, List<CateringPackage>>> call(NoParams params) async {
    return await repository.getPackages();
  }
}