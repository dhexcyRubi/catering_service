import '../../domain/entities/booking.dart';

abstract class BookingEvent {}

// Existing event for creating bookings
class SubmitBookingEvent extends BookingEvent {
  final Booking booking;
  SubmitBookingEvent(this.booking);
}

// --- ADD THIS NEW CLASS ---
class LoadMyBookingsEvent extends BookingEvent {}