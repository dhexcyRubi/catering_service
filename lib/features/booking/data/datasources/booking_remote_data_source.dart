import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<void> createBooking(BookingModel booking);
  Future<List<BookingModel>> getMyBookings(); // New method
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final FirebaseFirestore firestore;

  BookingRemoteDataSourceImpl({required this.firestore});

  @override
  Future<void> createBooking(BookingModel booking) async {
    // Save with the current User ID
    final user = FirebaseAuth.instance.currentUser;
    final bookingWithUser = {
      ...booking.toJson(),
      'userId': user?.uid ?? 'guest',
    };
    await firestore.collection('bookings').add(bookingWithUser);
  }

  @override
  Future<List<BookingModel>> getMyBookings() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return [];

    // Query Firestore: "Give me bookings where userId == Me"
    final snapshot = await firestore
        .collection('bookings')
        .where('userId', isEqualTo: user.uid)
        .get();

    return snapshot.docs.map((doc) {
      return BookingModel.fromFirestore(doc.data(), doc.id);
    }).toList();
  }
}