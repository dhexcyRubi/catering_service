import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/request_booking_usecase.dart';
import '../../data/datasources/booking_remote_data_source.dart'; // Import DataSource
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final RequestBookingUseCase requestBooking;
  final BookingRemoteDataSource dataSource; // Ensure this is injected

  BookingBloc({
    required this.requestBooking,
    required this.dataSource,
  }) : super(BookingInitial()) {
    
    // Handle Submit
    on<SubmitBookingEvent>((event, emit) async {
      emit(BookingLoading());
      try {
        await requestBooking(event.booking);
        emit(BookingSuccess(event.booking));
      } catch (e) {
        emit(BookingError("Failed to book: ${e.toString()}"));
      }
    });

    // --- ADD THIS HANDLER ---
    on<LoadMyBookingsEvent>((event, emit) async {
      emit(BookingLoading());
      try {
        // Fetch data from Firestore
        final bookings = await dataSource.getMyBookings();
        // Emit success state with the list
        emit(BookingListLoaded(bookings));
      } catch (e) {
        emit(BookingError("Failed to load history: ${e.toString()}"));
      }
    });
  }
}