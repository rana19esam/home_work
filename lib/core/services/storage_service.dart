import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants/app_constants.dart';

class StorageService extends GetxService {
  late final GetStorage box;

  Future<StorageService> init() async {
    await GetStorage.init(AppConstants.storageName);
    box = GetStorage();
    return this;
  }
}