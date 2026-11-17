import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar_YE': {
          'appName': 'إيجار',
          'settings_title': 'الإعدادات',
          'notifications': 'تفعيل الإشعارات',
          'dark_mode': 'الوضع الداكن',
          'app_language': 'لغة التطبيق',
          'about_app': 'حول التطبيق',
          'section_info': 'معلومات القسم',
          'app_details': 'تفاصيل العقار أو القسم هنا',
          'success': 'نجاح',
          'notice': 'تنبيه',
        },
        'en_US': {
          'appName': 'Ejar',
          'settings_title': 'Settings',
          'notifications': 'Enable Notifications',
          'dark_mode': 'Dark Mode',
          'app_language': 'App Language',
          'about_app': 'About App',
          'section_info': 'Section Information',
          'app_details': 'Property or Section details here',
          'success': 'Success',
          'notice': 'Notice',
        },
      };
}