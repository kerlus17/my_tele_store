part of 'add_product_to_cart_bloc.dart';

@freezed
class AddProductToCartEvent with _$AddProductToCartEvent {
  const factory AddProductToCartEvent.started() = _Started;
  const factory AddProductToCartEvent.addProduct({
    required ProductGetAllModel product,
    required int quantity,
  }) = AddNewProductCartEvent;

  const factory AddProductToCartEvent.handled({
    required bool isIncrement,

    required ProductGetAllModel product,
  }) = HandleState;



  const factory AddProductToCartEvent.delete({
    required CartItemModel product,
  }) = DeleteTheProduct;

  
  const factory AddProductToCartEvent.deleteAllCart() = DeleteAllCartEvent;

}
