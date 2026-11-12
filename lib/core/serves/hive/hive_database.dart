import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:tele_store/features/admin/add_notification/data/models/add_notification_model.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/hive_registrar.g.dart';

class HiveDatabase {
  factory HiveDatabase() => _instance;

  HiveDatabase._();

  static final HiveDatabase _instance = HiveDatabase._();

  Box<AddNotificationModel>? notificationBox;
  Box<ProductGetAllModel>? favouriteBox;

  Future<void> setup() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(AddNotificationModelAdapter());
    }


    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(ProductGetAllModelAdapter());
    }


    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(CategoryProductModelAdapter());
    }


    notificationBox = await Hive.openBox<AddNotificationModel>(
      'notifications_box',
    );
    favouriteBox = await Hive.openBox<ProductGetAllModel>('favoes_box');
  }

  Future<void> clearAllBoxes() async {
    await notificationBox!.clear();
    await favouriteBox!.clear();
  }
}
