import 'package:dartz/dartz.dart'; // Requires 'dartz' package
import '../error/failures.dart';

// Type = What the UseCase returns (e.g., Booking)
// Params = What the UseCase needs (e.g., BookingParams)
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {}