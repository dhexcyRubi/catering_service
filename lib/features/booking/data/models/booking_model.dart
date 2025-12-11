import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking.dart';

class BookingModel extends Booking {
  final String userId; // Add this field

  BookingModel({
    required String id,
    required this.userId, // Add to constructor
    required String clientName,
    required DateTime eventDate,
    required String location,
    required int guestCount,
    required String status,
  }) : super(
          id: id,
          clientName: clientName,
          eventDate: eventDate,
          location: location,
          guestCount: guestCount,
          status: status,
        );

  factory BookingModel.fromFirestore(Map<String, dynamic> json, String docId) {
    return BookingModel(
      id: docId,
      userId: json['userId'] ?? '', // Retrieve userId
      clientName: json['client_name'] ?? '',
      eventDate: (json['event_date'] as Timestamp).toDate(),
      location: json['location'] ?? '',
      guestCount: json['guest_count'] ?? 0,
      status: json['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId, // Save userId
      'client_name': clientName,
      'event_date': Timestamp.fromDate(eventDate),
      'location': location,
      'guest_count': guestCount,
      'status': status,
    };
  }
}