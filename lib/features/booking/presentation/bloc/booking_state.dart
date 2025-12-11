import '../../domain/entities/booking.dart';

abstract class BookingState {}

// Initial state (form is empty/ready)
class BookingInitial extends BookingState {}

// Loading spinner (while waiting for API)
class BookingLoading extends BookingState {}

// Success dialog/navigation (For creating a NEW booking)
class BookingSuccess extends BookingState {
  final Booking booking; // The confirmed booking data
  BookingSuccess(this.booking);
}

// NEW: Success state for fetching the LIST of bookings
class BookingListLoaded extends BookingState {
  final List<Booking> bookings;
  BookingListLoaded(this.bookings);
}

// Error snackbar
class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}