import '../../domain/entities/booking.dart';
import '../../domain/repositories/i_booking_repository.dart';
import '../datasources/booking_remote_data_source.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements IBookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Booking> createBooking(Booking booking) async {
    // Convert Entity -> Model
    final bookingModel = BookingModel(
      id: booking.id,
      userId: '', // <--- FIX: Pass empty string. DataSource will overwrite this with real User ID.
      clientName: booking.clientName,
      eventDate: booking.eventDate,
      location: booking.location,
      guestCount: booking.guestCount,
      status: booking.status,
    );

    // Call API
    // The Data Source will attach the actual Firebase User ID before saving
    await remoteDataSource.createBooking(bookingModel);

    return booking; 
  }

  @override
  Future<List<Booking>> getBookings() async {
    // This fetches bookings. If you implemented 'getMyBookings' in the data source, use that.
    final models = await remoteDataSource.getMyBookings(); 
    return models; 
  }
}