import 'package:get/get.dart';
import '../data/models/category_model.dart';
import '../data/repositories/category_repository.dart';

class CategoryController extends GetxController {
  final CategoryRepository _repository;

  CategoryController(this._repository);

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final items = await _repository.getCategories();
      categories.assignAll(items);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addCategory(String name, String? description) async {
    isSubmitting.value = true;
    try {
      final created = await _repository.createCategory(
        name: name,
        description: description,
      );
      categories.add(created);
      Get.snackbar('تمت الإضافة', 'تم إضافة القسم بنجاح');
      return true;
    } catch (e) {
      Get.snackbar('تعذر الإضافة', e.toString().replaceFirst('Exception: ', ''));
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<bool> editCategory(int id, String name, String? description) async {
    isSubmitting.value = true;
    try {
      final updated = await _repository.updateCategory(
        id: id,
        name: name,
        description: description,
      );
      final index = categories.indexWhere((c) => c.id == id);
      if (index != -1) {
        categories[index] = updated;
      }
      Get.snackbar('تم التعديل', 'تم تحديث القسم بنجاح');
      return true;
    } catch (e) {
      Get.snackbar('تعذر التعديل', e.toString().replaceFirst('Exception: ', ''));
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> removeCategory(int id) async {
    try {
      await _repository.deleteCategory(id);
      categories.removeWhere((c) => c.id == id);
      Get.snackbar('تم الحذف', 'تم حذف القسم بنجاح');
    } catch (e) {
      Get.snackbar('تعذر الحذف', e.toString().replaceFirst('Exception: ', ''));
    }
  }
}