import '../entities/booking.dart';
import '../repositories/i_booking_repository.dart';

class RequestBookingUseCase {
  final IBookingRepository repository;

  RequestBookingUseCase(this.repository);

  // The 'call' method makes the class callable like a function
  Future<Booking> call(Booking booking) async {
    return await repository.createBooking(booking);
  }
}