// ignore_for_file: dead_code

import 'package:catering_services/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:catering_services/features/booking/presentation/bloc/booking_event.dart';
import 'package:catering_services/features/booking/presentation/bloc/booking_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // 1. Trigger the event to load bookings immediately when page opens
      create: (context) => sl<BookingBloc>()..add(LoadMyBookingsEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text("My Booking History")),
        body: BlocBuilder<BookingBloc, BookingState>(
          builder: (context, state) {
            // 2. Show Loading Spinner
            if (state is BookingLoading) {
              return const Center(child: CircularProgressIndicator());
            } 
            // 3. Show Error Message
            else if (state is BookingError) {
              return Center(child: Text("Error: ${state.message}"));
            } 
            // 4. Show The List
            else if (state is BookingListLoaded) {
              if (state.bookings.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy, size: 60, color: Colors.grey),
                      SizedBox(height: 10),
                      Text("No bookings found.", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.bookings.length,
                itemBuilder: (context, index) {
                  final booking = state.bookings[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        backgroundColor: booking.status == 'Pending' ? Colors.orange : Colors.green,
                        child: Icon(
                          booking.status == 'Pending' ? Icons.hourglass_bottom : Icons.check,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(booking.location, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Text("Date: ${booking.eventDate.toString().split(' ')[0]}"),
                          Text("Guests: ${booking.guestCount}"),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: booking.status == 'Pending' ? Colors.orange[50] : Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: booking.status == 'Pending' ? Colors.orange : Colors.green,
                          ),
                        ),
                        child: Text(
                          booking.status, 
                          style: TextStyle(
                            color: booking.status == 'Pending' ? Colors.orange[800] : Colors.green[800],
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}