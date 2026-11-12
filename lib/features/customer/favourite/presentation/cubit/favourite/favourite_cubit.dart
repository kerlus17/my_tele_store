import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tele_store/core/serves/hive/hive_database.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

part 'favourite_state.dart';
part 'favourite_cubit.freezed.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit() : super(FavouriteState.initial());

  Future<void> manageFavourite({required ProductGetAllModel product}) async {
    emit(
      FavouriteState.initial(),
    );

    final theindexFind = await HiveDatabase().favouriteBox!.values
        .toList()
        .indexWhere((element) => element.id == product.id);
    if (theindexFind != -1) {
      await HiveDatabase().favouriteBox!.deleteAt(theindexFind);
    } else {
      await HiveDatabase().favouriteBox!.add(
        product
      );
    }

    emit(
      FavouriteState.addAndRemove(),
    );
  }

  bool isFavourite(String productId) {
    return HiveDatabase().favouriteBox!.values.toList().any(
      (element) => element.id == productId,
    );
  }

  List<ProductGetAllModel> get getAllFavourites {
    return HiveDatabase().favouriteBox!.values.toList();
  }
}
