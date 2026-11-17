import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/locale/locale_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('settings_title'.tr), // استخدام مفتاح الترجمة
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Obx(() => SwitchListTile(
                title: Text('notifications'.tr), // استخدام مفتاح الترجمة
                value: controller.notificationsEnabled.value,
                onChanged: (val) => controller.toggleNotifications(val),
              )),
          const Divider(),
          GetBuilder<ThemeController>(
            builder: (tc) => SwitchListTile(
              title: Text('dark_mode'.tr), // استخدام مفتاح الترجمة
              value: tc.isDarkMode,
              onChanged: (_) => tc.toggleTheme(),
            ),
          ),
          const Divider(),
          ListTile(
            title: Text('app_language'.tr), // استخدام مفتاح الترجمة
            subtitle: Text(Get.locale?.languageCode == 'ar' ? 'العربية' : 'English'),
            trailing: const Icon(Icons.language),
            onTap: () => localeController.toggleLanguage(),
          ),
        ],
      ),
    );
  }
}