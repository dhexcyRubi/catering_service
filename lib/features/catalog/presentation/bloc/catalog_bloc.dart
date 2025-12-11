import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/catering_package.dart';
import '../../domain/usecases/get_packages_usecase.dart';

// Events
abstract class CatalogEvent {}
class LoadCatalogEvent extends CatalogEvent {}

// States
abstract class CatalogState {}
class CatalogInitial extends CatalogState {}
class CatalogLoading extends CatalogState {}
class CatalogLoaded extends CatalogState {
  final List<CateringPackage> packages;
  CatalogLoaded(this.packages);
}
class CatalogError extends CatalogState {
  final String message;
  CatalogError(this.message);
}

// BLoC
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetPackagesUseCase getPackages;

  CatalogBloc({required this.getPackages}) : super(CatalogInitial()) {
    on<LoadCatalogEvent>((event, emit) async {
      emit(CatalogLoading());
      final result = await getPackages(NoParams());
      
      result.fold(
        (failure) => emit(CatalogError(failure.message)),
        (packages) => emit(CatalogLoaded(packages)),
      );
    });
  }
}