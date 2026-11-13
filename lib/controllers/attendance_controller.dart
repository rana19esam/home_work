import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'student_model.dart';

class AttendanceController extends GetxController {
  final RxList<Student> _students = <Student>[
    Student(id: '1', fullName: 'أحمد محمود علي حسن', academicNumber: '2021001', isPresent: false),
    Student(id: '2', fullName: 'سارة خالد عبد الله أحمد', academicNumber: '2021002', isPresent: true),
    Student(id: '3', fullName: 'محمد علي إبراهيم سالم', academicNumber: '2021003', isPresent: false),
    Student(id: '4', name: 'نورة الفهد عبد الرحمن', academicNumber: '2021004', isPresent: false),
  ].obs;

  final RxString searchQuery = ''.obs;

  List<Student> get filteredStudents {
    if (searchQuery.isEmpty) return _students;
    return _students
        .where((s) => s.fullName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
                      s.academicNumber.contains(searchQuery.value))
        .toList();
  }

  int get totalStudents => _students.length;
  int get presentCount => _students.where((s) => s.isPresent).length;
  int get absentCount => totalStudents - presentCount;
  
  // حساب نسبة الحضور المئوية المطلوبة في الواجب
  double get attendancePercentage {
    if (totalStudents == 0) return 0.0;
    return (presentCount / totalStudents) * 100;
  }

  // تغيير الحالة مع ميزة التراجع (Undo) في الـ SnackBar
  void toggleAttendance(String id) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      final previousStatus = _students[index].isPresent;
      final newStatus = !previousStatus;
      _students[index].isPresent = newStatus;
      _students.refresh();

      final studentName = _students[index].fullName;

      Get.rawSnackbar(
        message: 'تم تغيير حالة $studentName إلى: ${newStatus ? 'حاضر' : 'غائب'}',
        backgroundColor: newStatus ? Colors.green : Colors.red,
        duration: const Duration(seconds: 3),
        snackPosition: SnackPosition.BOTTOM,
        mainButton: TextButton(
          onPressed: () {
            // التراجع عن التغيير (Undo)
            _students[index].isPresent = previousStatus;
            _students.refresh();
            if (Get.isSnackbarOpen) Get.back();
          },
          child: const Text('تراجع (Undo)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      );
    }
  }

  void markAllPresent() {
    for (var s in _students) {
      s.isPresent = true;
    }
    _students.refresh();
    Get.rawSnackbar(message: 'تم تحضير جميع الطلاب', backgroundColor: Colors.green);
  }

  void resetAll() {
    for (var s in _students) {
      s.isPresent = false;
    }
    _students.refresh();
    Get.rawSnackbar(message: 'تم تصفير كشف الحضور', backgroundColor: Colors.orange);
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query.trim();
  }
}