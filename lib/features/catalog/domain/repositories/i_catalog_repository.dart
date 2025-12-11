import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/catering_package.dart';

abstract class ICatalogRepository {
  Future<Either<Failure, List<CateringPackage>>> getPackages();
}