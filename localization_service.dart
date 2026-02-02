import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocalizationService extends Translations {
  static final locale = Locale('ar', 'SA');
  static final fallbackLocale = Locale('en', 'US');

  static final langs = ['العربية', 'English'];
  static final locales = [Locale('ar', 'SA'), Locale('en', 'US')];

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'login': 'Login',
          'signup': 'Sign Up',
          'email': 'Email',
          'password': 'Password',
          'name': 'Full Name',
          'no_account': "Don't have an account? Create one",
          'all_lists': 'All Lists',
          'tasks': 'Tasks',
          'no_tasks': 'Nothing to do',
          'today': 'Today',
          'search': 'Search',
          'add_task': 'New Task',
          'task_hint': 'Enter task here',
          'save': 'Save',
          'cancel': 'Cancel',
          'settings': 'Settings',
          'language': 'Change Language',
          'categories': 'Task Lists',
          'default': 'Default',
          'wishes': 'Wishes',
          'shopping': 'Shopping',
          'personal': 'Personal',
          'work': 'Work',
          'done': 'Done',
          'new_list': 'New List',
          'edit_list': 'Edit List',
          'delete_list': 'Delete List',
          'list_name': 'List Name',
          'what_to_do': 'What needs to be done?',
          'deadline': 'Deadline',
          'no_date': 'No date set',
          'notifications': 'Notifications',
          'no_notif_msg': 'No notifications if no date is set',
          'add_to_list': 'Add to list',
          'error': 'Error',
          'fill_all': 'Please fill all fields',
          'login_error': 'Invalid email or password',
          'email_exists': 'Email already exists',
        },
        'ar_SA': {
          'login': 'تسجيل الدخول',
          'signup': 'إنشاء حساب',
          'email': 'البريد الإلكتروني',
          'password': 'كلمة المرور',
          'name': 'الاسم الكامل',
          'no_account': 'ليس لديك حساب؟ إنشاء حساب جديد',
          'all_lists': 'جميع القوائم',
          'tasks': 'مهام',
          'no_tasks': 'لا شيء للقيام به',
          'today': 'اليوم',
          'search': 'البحث',
          'add_task': 'مهمة جديدة',
          'task_hint': 'ادخل هنا وظيفة',
          'save': 'حفظ',
          'cancel': 'إلغاء',
          'settings': 'الإعدادات',
          'language': 'تغيير اللغة',
          'categories': 'قوائم المهام',
          'default': 'افتراضي',
          'wishes': 'الأماني',
          'shopping': 'التسوق',
          'personal': 'الشخصية',
          'work': 'العمل',
          'done': 'انتهى',
          'new_list': 'قائمة جديدة',
          'edit_list': 'تعديل القائمة',
          'delete_list': 'حذف القائمة',
          'list_name': 'اسم القائمة',
          'what_to_do': 'ما الذي يجب عمله؟',
          'deadline': 'الموعد النهائي',
          'no_date': 'تاريخ لم يحدد بعد',
          'notifications': 'الإخطارات',
          'no_notif_msg': 'لا إخطارات إذا تاريخ لم يحدد بعد',
          'add_to_list': 'أضف إلى قائمة',
          'error': 'خطأ',
          'fill_all': 'يرجى ملء جميع الحقول',
          'login_error': 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
          'email_exists': 'البريد الإلكتروني مسجل بالفعل',
        }
      };

  void changeLocale(String lang) {
    final locale = _getLocaleFromLang(lang);
    Get.updateLocale(locale);
  }

  Locale _getLocaleFromLang(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale!;
  }
}
