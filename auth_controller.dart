import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/database_helper.dart';
import '../views/home_view.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  var isPasswordVisible = false.obs;
  var currentUserId = 0.obs;
  var currentUserName = ''.obs;

  void login() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      final user = await DatabaseHelper.instance.loginUser(
        emailController.text,
        passwordController.text,
      );

      if (user != null) {
        currentUserId.value = user['id'];
        currentUserName.value = user['name'];
        Get.offAll(() => HomeView());
      } else {
        Get.snackbar('خطأ', 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
      }
    } else {
      Get.snackbar('تنبيه', 'يرجى ملء جميع الحقول',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orangeAccent,
          colorText: Colors.white);
    }
  }

  void signup() async {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      try {
        int id = await DatabaseHelper.instance.registerUser(
          nameController.text,
          emailController.text,
          passwordController.text,
        );
        currentUserId.value = id;
        currentUserName.value = nameController.text;
        
        // إضافة تصنيفات افتراضية للمستخدم الجديد
        await DatabaseHelper.instance.addCategory(id, 'افتراضي');
        await DatabaseHelper.instance.addCategory(id, 'الأماني');
        await DatabaseHelper.instance.addCategory(id, 'التسوق');

        Get.offAll(() => HomeView());
      } catch (e) {
        Get.snackbar('خطأ', 'البريد الإلكتروني مسجل بالفعل',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
      }
    } else {
      Get.snackbar('تنبيه', 'يرجى ملء جميع الحقول',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orangeAccent,
          colorText: Colors.white);
    }
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
