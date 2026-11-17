import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pin_controller.dart';

class PinScreen extends GetView<PinController> {
  const PinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline_rounded, size: 60, color: Color(0xFF1565C0)),
                const SizedBox(height: 15),
                Text(
                  controller.isCreatingPin ? 'pin_title_create'.tr : 'pin_title_enter'.tr,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'pin_subtitle'.tr,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 25),
                
                // نقاط إدخال الرمز (4 دوائر)
                Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (index) {
                        bool isFilled = index < controller.enteredPin.value.length;
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isFilled ? const Color(0xFF1565C0) : Colors.transparent,
                            border: Border.all(color: const Color(0xFF1565C0), width: 2),
                          ),
                        );
                      }),
                    )),
                const SizedBox(height: 30),

                // لوحة المفاتيح الرقمية مقيدة بعرض ثابت (300 بكسل) لتجنب التمدد على سطح المكتب
                SizedBox(
                  width: 300,
                  child: GridView.builder(
                    itemCount: 12,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                    ),
                    itemBuilder: (context, index) {
                      if (index == 9) return const SizedBox();
                      if (index == 10) {
                        return _buildNumButton('0');
                      }
                      if (index == 11) {
                        return Center(
                          child: IconButton(
                            onPressed: () => controller.removeDigit(),
                            icon: const Icon(Icons.backspace_outlined, size: 24),
                          ),
                        );
                      }
                      return _buildNumButton('${index + 1}');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumButton(String number) {
    return InkWell(
      onTap: () => controller.addDigit(number),
      borderRadius: BorderRadius.circular(40),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.withValues(alpha: 0.1),
        ),
        child: Text(
          number,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}