import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/calculate_quotation.dart';

// States
abstract class QuotationState {}
class QuotationInitial extends QuotationState {}
class QuotationCalculated extends QuotationState {
  final Quotation quotation;
  QuotationCalculated(this.quotation);
}

// Cubit (Controller)
class QuotationCubit extends Cubit<QuotationState> {
  final CalculateQuotation calculateQuotation;

  QuotationCubit({required this.calculateQuotation}) : super(QuotationInitial());

  void onInputsChanged({
    required String guestCountStr,
    required double packagePrice,
    List<double>? addOns,
  }) {
    final int guestCount = int.tryParse(guestCountStr) ?? 0;

    // Execute the pure business logic
    final result = calculateQuotation(
      guestCount: guestCount,
      packagePricePerHead: packagePrice,
      addOnPrices: addOns,
    );

    // Emit new state to update UI
    emit(QuotationCalculated(result));
  }
}