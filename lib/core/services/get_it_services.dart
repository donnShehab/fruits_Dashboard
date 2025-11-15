import 'package:fruit_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:fruit_dashboard/core/repos/images_repo/images_repo_impl.dart';
import 'package:fruit_dashboard/core/repos/product_repo/product_repo_impl.dart';
import 'package:fruit_dashboard/core/repos/product_repo/products_repo.dart';
import 'package:fruit_dashboard/core/services/database_service.dart';
import 'package:fruit_dashboard/core/services/fire_storage.dart';
import 'package:fruit_dashboard/core/services/firestore_service.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:fruit_dashboard/core/services/supbabase_storage_service.dart';
import 'package:fruit_dashboard/feature/order/data/repos/order_repo_impl.dart';
import 'package:fruit_dashboard/feature/order/domain/repos/orders_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupGetIt() {
  // firebase stroage service injection
  getIt.registerSingleton<StorageService>(FireStorage());

  // switch service bwt firebase and supabase just 'Cloud Storage'

  // subapase storage service injection
  // getIt.registerSingleton<StorageService>(SupbabaseStorageService());

  getIt.registerSingleton<DataBaseService>(FireStoreService());
  getIt.registerSingleton<ImagesRepo>(
    ImagesRepoImpl(getIt.get<StorageService>()),
  );
  getIt.registerSingleton<ProductsRepo>(
    ProductsRepoImpl(getIt.get<DataBaseService>()),
  );
  getIt.registerSingleton<OrdersRepo>(
    OrderRepoImpl(getIt.get<DataBaseService>()),
  );
}
