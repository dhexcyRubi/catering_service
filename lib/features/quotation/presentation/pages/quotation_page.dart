import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/quotation_cubit.dart';
import '../../../../injection_container.dart'; // Import service locator

class QuotationPage extends StatelessWidget {
  const QuotationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<QuotationCubit>(), // Uses Injection
      child: Scaffold(
        appBar: AppBar(title: const Text("Price Calculator")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _QuotationView(),
        ),
      ),
    );
  }
}

class _QuotationView extends StatelessWidget {
  final double currentPackagePrice = 450.00; // Example price

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuotationCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Estimate", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text("Package: Standard Buffet (₱450/head)"),
        const SizedBox(height: 20),
        
        TextField(
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Number of Guests",
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.people),
          ),
          onChanged: (value) {
            cubit.onInputsChanged(
              guestCountStr: value,
              packagePrice: currentPackagePrice,
            );
          },
        ),
        const SizedBox(height: 30),
        
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: BlocBuilder<QuotationCubit, QuotationState>(
            builder: (context, state) {
              if (state is QuotationCalculated) {
                return Column(
                  children: [
                    _row("Subtotal", state.quotation.basePrice),
                    const Divider(),
                    _row("TOTAL ESTIMATE", state.quotation.totalPrice, isBold: true),
                  ],
                );
              }
              return const Center(child: Text("Enter guest count to see price."));
            },
          ),
        ),
      ],
    );
  }

  Widget _row(String label, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(
            "₱ ${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: isBold ? 24 : 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.blue[800] : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}