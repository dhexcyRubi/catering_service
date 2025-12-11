import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/catering_package.dart';
import '../../domain/repositories/i_catalog_repository.dart';

class CatalogRepositoryImpl implements ICatalogRepository {
  @override
  Future<Either<Failure, List<CateringPackage>>> getPackages() async {
    try {
      // Simulate API Call / Hardcoded Data
      await Future.delayed(const Duration(seconds: 1)); 
      
      final List<CateringPackage> mockPackages = [
        CateringPackage(
          id: '1',
          name: 'Budget Buffet',
          description: 'Rice, 2 Viands, Dessert, Iced Tea',
          price: 350.00,
          imageUrl: 'assets/budget.png',
        ),
        CateringPackage(
          id: '2',
          name: 'Premium Plated',
          description: 'Steak, Mashed Potato, Soup, Wine',
          price: 1200.00,
          imageUrl: 'assets/premium.png',
        ),
      ];

      return Right(mockPackages);
    } catch (e) {
      return const Left(ServerFailure("Failed to load menu"));
    }
  }
}