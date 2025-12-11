import '../entities/quotation.dart';

class CalculateQuotation {
  // Use Case is a simple callable class
  Quotation call({
    required int guestCount,
    required double packagePricePerHead,
    List<double>? addOnPrices, // Optional list of extra costs
  }) {
    // 1. Calculate Base Price (Guest Count * Package Price)
    final double basePrice = guestCount * packagePricePerHead;

    // 2. Calculate Total Add-ons
    double totalAddOns = 0;
    if (addOnPrices != null) {
      for (var price in addOnPrices) {
        totalAddOns += price;
      }
    }

    // 3. Final Total
    final double grandTotal = basePrice + totalAddOns;

    return Quotation(
      guestCount: guestCount,
      basePrice: basePrice,
      addOnsPrice: totalAddOns,
      totalPrice: grandTotal,
    );
  }
}