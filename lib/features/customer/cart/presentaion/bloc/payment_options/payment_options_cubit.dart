import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tele_store/core/enums/payment_enum.dart';
part 'payment_options_state.dart';
part 'payment_options_cubit.freezed.dart';

class PaymentOptionsCubit extends Cubit<PaymentOptionsState> {
  PaymentOptionsCubit() : super(PaymentOptionsState.initial());

  PaymentMethod payment = PaymentMethod.cash;

  void changePaymentMethod(PaymentMethod method) {
    payment = method;
    emit(PaymentOptionsState.paymentSelect(navBarenum: method));
  }
}
