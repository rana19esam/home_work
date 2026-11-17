import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../../core/services/session_service.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionService = Get.find<SessionService>();
    return Scaffold(
      appBar: AppBar(
        title: Text('appName'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed('/settings'),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Get.toNamed('/about/app_details'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => sessionService.logout(),
          ),
        ],
      ),
      body: controller.obx(
        (state) => ListView.builder(
          itemCount: state?.length ?? 0,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.home_work_rounded, color: Color(0xFF1565C0)),
                title: Text(state![index], style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            );
          },
        ),
        onLoading: const Center(child: CircularProgressIndicator()),
        onError: (error) => Center(child: Text('خطأ: $error')),
      ),
    );
  }
}