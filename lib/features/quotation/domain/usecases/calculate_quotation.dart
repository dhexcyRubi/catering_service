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

// You also need the Entity for this to work!
class Quotation {
  final double basePrice;
  final double addOnsPrice;
  final double totalPrice;
  final int guestCount;

  Quotation({
    required this.basePrice,
    required this.addOnsPrice,
    required this.totalPrice,
    required this.guestCount,
  });
}