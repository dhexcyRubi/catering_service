import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth

// Feature: Auth (Login)
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/i_auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Feature: Booking
import 'features/booking/data/datasources/booking_remote_data_source.dart';
import 'features/booking/data/repositories/booking_repository_impl.dart';
import 'features/booking/domain/repositories/i_booking_repository.dart';
import 'features/booking/domain/usecases/request_booking_usecase.dart';
import 'features/booking/presentation/bloc/booking_bloc.dart';

// Feature: Catalog
import 'features/catalog/data/repositories/catalog_repository_impl.dart';
import 'features/catalog/domain/repositories/i_catalog_repository.dart';
import 'features/catalog/domain/usecases/get_packages_usecase.dart';
import 'features/catalog/presentation/bloc/catalog_bloc.dart';

// Feature: Quotation
import 'features/quotation/domain/usecases/calculate_quotation.dart';
import 'features/quotation/presentation/bloc/quotation_cubit.dart';

final sl = GetIt.instance; // SL = Service Locator

Future<void> init() async {
  // ! --- External Dependencies ---
  // Register Firebase instances so we can inject them anywhere
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // ! --- Feature: Auth (Login) ---
  // Bloc
  sl.registerFactory(() => AuthBloc(loginUseCase: sl()));
  // Use Case
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  // Repository
  sl.registerLazySingleton<IAuthRepository>(
      () => AuthRepositoryImpl(firebaseAuth: sl()));

  // ! --- Feature: Booking ---
  // Bloc
  // UPDATE: Injected 'dataSource' so MyBookingsPage can fetch history
  sl.registerFactory(() => BookingBloc(
        requestBooking: sl(),
        dataSource: sl(), 
      ));
  
  // Use Case
  sl.registerLazySingleton(() => RequestBookingUseCase(sl()));
  // Repository
  sl.registerLazySingleton<IBookingRepository>(
      () => BookingRepositoryImpl(remoteDataSource: sl()));
  // Data Source
  sl.registerLazySingleton<BookingRemoteDataSource>(
      () => BookingRemoteDataSourceImpl(firestore: sl()));

  // ! --- Feature: Catalog ---
  // Bloc
  sl.registerFactory(() => CatalogBloc(getPackages: sl()));
  // Use Case
  sl.registerLazySingleton(() => GetPackagesUseCase(sl()));
  // Repository
  sl.registerLazySingleton<ICatalogRepository>(
      () => CatalogRepositoryImpl()); 

  // ! --- Feature: Quotation ---
  // Cubit
  sl.registerFactory(() => QuotationCubit(calculateQuotation: sl()));
  // Use Case
  sl.registerLazySingleton(() => CalculateQuotation());
}