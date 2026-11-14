import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tele_store/core/serves/graphql/api_result.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';
import 'package:tele_store/features/customer/cart/data/repo/cart_repo.dart';

part 'add_product_to_cart_event.dart';
part 'add_product_to_cart_state.dart';
part 'add_product_to_cart_bloc.freezed.dart';

class AddProductToCartBloc
    extends Bloc<AddProductToCartEvent, AddProductToCartState> {
  AddProductToCartBloc(this._repo) : super(AddProductToCartState.initial()) {
    on<AddNewProductCartEvent>(_onAddProduct);
    on<HandleState>(_handle);
    on<DeleteTheProduct>(_delete);
    on<DeleteAllCartEvent>(_clear);
  }

  final cartRepo _repo;

  Future<void> _onAddProduct(
    AddNewProductCartEvent event,
    Emitter<AddProductToCartState> emit,
  ) async {
    emit(
      AddProductToCartState.loading(
        indexId: int.parse(event.product.id ?? '0'),
      ),
    );
    final result = await _repo.addProductToCart(
      product: event.product,
      quantity: event.quantity,
    );

    result.when(
      success: (_) => emit(AddProductToCartState.success()),
      failure: (error) => emit(AddProductToCartState.error(error: error)),
    );
  }

  Future<void> _delete(
    DeleteTheProduct event,
    Emitter<AddProductToCartState> emit,
  ) async {
    emit(
      AddProductToCartState.loading(
        indexId: int.parse(event.product.product.id ?? '0'),
      ),
    );
    final result = await _repo.removeProduct(event.product.docId);

    result.when(
      success: (_) => emit(AddProductToCartState.success()),
      failure: (error) => emit(AddProductToCartState.error(error: error)),
    );
  }

  Future<void> _clear(
    DeleteAllCartEvent event,
    Emitter<AddProductToCartState> emit,
  ) async {
    emit(
      AddProductToCartState.loadingAll(),
    );
    final result = await _repo.clearCart();

    result.when(
      success: (_) => emit(AddProductToCartState.success()),
      failure: (error) => emit(AddProductToCartState.error(error: error)),
    );
  }

  FutureOr<void> _handle(
    HandleState event,
    Emitter<AddProductToCartState> emit,
  ) async {
    emit(
      AddProductToCartState.loading(
        indexId: int.parse(event.product.id ?? '0'),
      ),
    );

    final ApiResult<void> result;

    if (event.isIncrement) {
      result = await _repo.addProductToCart(product: event.product);
    } else {
      final docId = event.product.id;
      if (docId == null) {
        emit(const AddProductToCartState.error(error: 'Invalid product'));
        return;
      }
      result = await _repo.decrementProduct(docId);
    }

    result.when(
      success: (_) => emit(const AddProductToCartState.success()),
      failure: (error) => emit(AddProductToCartState.error(error: error)),
    );
  }
}
