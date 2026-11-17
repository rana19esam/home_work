import 'package:get/get.dart';
import '../../data/datasources/pin_local_datasource.dart';
import '../../data/repositories/pin_repository_impl.dart';
import '../../domain/repositories/pin_repository.dart';
import '../../domain/usecases/manage_pin_usecase.dart';
import '../controllers/pin_controller.dart';

class PinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PinLocalDataSource());
    Get.lazyPut<PinRepository>(() => PinRepositoryImpl(Get.find()));
    Get.lazyPut(() => ManagePinUseCase(Get.find()));
    Get.lazyPut(() => PinController(Get.find()));
  }
}
