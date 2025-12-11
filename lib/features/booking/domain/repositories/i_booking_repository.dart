import '../entities/booking.dart';

abstract class IBookingRepository {
  // Returns a Booking or throws an error
  Future<Booking> createBooking(Booking booking);
  
  // Returns a list of Bookings
  Future<List<Booking>> getBookings();
}