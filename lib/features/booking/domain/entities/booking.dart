class Booking {
  final String id;
  final String clientName;
  final DateTime eventDate;
  final String location;
  final int guestCount;
  final String status; // e.g., "Pending", "Confirmed"

  Booking({
    required this.id,
    required this.clientName,
    required this.eventDate,
    required this.location,
    required this.guestCount,
    required this.status,
  });
}