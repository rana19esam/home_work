import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استقبال الـ parameter المرسل
    final String? paramDetails = Get.parameters['details'];
    
    // إذا كان الباراميتر موجوداً، نحاول ترجمته إن كان مفتاحاً أو عرضه، وإلا نستخدم النص الافتراضي المترجم
    String displayDetails = 'app_details'.tr;
    if (paramDetails != null && paramDetails.isNotEmpty && paramDetails != 'app_details') {
      // إذا كان النص المرسل موجوداً في قاموس الترجمات، نقوم بترجمته، وإلا نعرضه كما هو
      displayDetails = paramDetails.tr; 
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('about_app'.tr),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'section_info'.tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                displayDetails,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}