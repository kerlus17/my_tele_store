part of 'payment_options_cubit.dart';

@freezed
class PaymentOptionsState with _$PaymentOptionsState {
  const factory PaymentOptionsState.initial() = _Initial;
   const factory PaymentOptionsState.paymentSelect({required PaymentMethod navBarenum}) =
      PaymentSelectState;
}
