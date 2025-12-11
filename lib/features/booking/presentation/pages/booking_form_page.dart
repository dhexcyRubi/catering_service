import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/booking.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';
import '../bloc/booking_state.dart';
import '../../../../injection_container.dart'; // Service Locator

class BookingFormPage extends StatelessWidget {
  const BookingFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<BookingBloc>(),
      child: Scaffold(
        backgroundColor: Colors.grey[50], // Light background
        appBar: AppBar(
          title: const Text("Create New Booking"),
          centerTitle: true,
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueAccent, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(20.0),
          child: _BookingForm(),
        ),
      ),
    );
  }
}

class _BookingForm extends StatefulWidget {
  const _BookingForm();

  @override
  State<_BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<_BookingForm> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _guestCountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final booking = Booking(
        id: '', // Firestore generates this
        clientName: _nameController.text,
        eventDate: _selectedDate,
        location: _locationController.text,
        guestCount: int.parse(_guestCountController.text),
        status: "Pending",
      );

      // Trigger BLoC event
      context.read<BookingBloc>().add(SubmitBookingEvent(booking));
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blueAccent,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingBloc, BookingState>(
      listener: (context, state) {
        if (state is BookingSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Booking Request Sent Successfully!"),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context); // Return to Dashboard
        } else if (state is BookingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: ${state.message}"), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        if (state is BookingLoading) {
          return const SizedBox(
            height: 400,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- FORM CARD ---
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Text(
                        "Event Details",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                      ),
                      const Divider(height: 30),
                      
                      // Client Name
                      TextFormField(
                        controller: _nameController,
                        decoration: _inputDecoration("Client Name", Icons.person),
                        validator: (v) => v!.isEmpty ? "Please enter client name" : null,
                      ),
                      const SizedBox(height: 20),
                      
                      // Location
                      TextFormField(
                        controller: _locationController,
                        decoration: _inputDecoration("Event Location", Icons.location_on),
                        validator: (v) => v!.isEmpty ? "Please enter location" : null,
                      ),
                      const SizedBox(height: 20),
                      
                      // Guest Count
                      TextFormField(
                        controller: _guestCountController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration("Number of Guests", Icons.groups),
                        validator: (v) => v!.isEmpty ? "Please enter guest count" : null,
                      ),
                      const SizedBox(height: 20),
                      
                      // Date Picker
                      InkWell(
                        onTap: _pickDate,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month, color: Colors.blueAccent),
                              const SizedBox(width: 12),
                              Text(
                                "Date: ${_selectedDate.toLocal().toString().split(' ')[0]}",
                                style: const TextStyle(fontSize: 16, color: Colors.black87),
                              ),
                              const Spacer(),
                              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),

              // --- SUBMIT BUTTON ---
              ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("CONFIRM BOOKING", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper for consistent input styling
  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blueAccent),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
    );
  }
}