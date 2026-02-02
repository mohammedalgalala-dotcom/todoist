import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/task_model.dart';
import '../services/database_helper.dart';
import '../controllers/auth_controller.dart';
import 'package:intl/intl.dart';

class TaskController extends GetxController {
  final AuthController authController = Get.find<AuthController>();
  
  var tasks = <TaskModel>[].obs;
  final TextEditingController taskTextController = TextEditingController();
  final TextEditingController categoryTextController = TextEditingController();
  final TextEditingController searchTextController = TextEditingController();
  
  var selectedDate = ''.obs;
  var isSearchVisible = false.obs;
  var searchQuery = ''.obs;

  var categories = <Map<String, dynamic>>[].obs;
  var selectedCategory = 'جميع القوائم'.obs;
  var selectedCategoryForNewTask = 'افتراضي'.obs;

  // For editing
  TaskModel? editingTask;

  @override
  void onInit() {
    super.onInit();
    refreshData();
  }

  void refreshData() async {
    int userId = authController.currentUserId.value;
    if (userId != 0) {
      final dbTasks = await DatabaseHelper.instance.getTasks(userId);
      tasks.value = dbTasks.map((map) => TaskModel.fromMap(map)).toList();

      final dbCategories = await DatabaseHelper.instance.getCategories(userId);
      var cats = <Map<String, dynamic>>[
        {'name': 'جميع القوائم', 'icon': Icons.home},
      ];
      cats.addAll(dbCategories.map((map) => {'id': map['id'], 'name': map['name'], 'icon': Icons.list}));
      cats.add({'name': 'انتهى', 'icon': Icons.check_box});
      categories.value = cats;
    }
  }

  List<TaskModel> get filteredTasks {
    List<TaskModel> list = [];
    if (selectedCategory.value == 'جميع القوائم') {
      list = tasks;
    } else if (selectedCategory.value == 'انتهى') {
      list = tasks.where((task) => task.isDone).toList();
    } else {
      list = tasks.where((task) => task.category == selectedCategory.value).toList();
    }

    if (searchQuery.value.isNotEmpty) {
      list = list.where((task) => task.title.contains(searchQuery.value)).toList();
    }
    return list;
  }

  void onSearch(String query) {
    searchQuery.value = query;
  }

  void toggleSearch() {
    isSearchVisible.value = !isSearchVisible.value;
    if (!isSearchVisible.value) {
      searchQuery.value = '';
      searchTextController.clear();
    }
  }

  void addTask() async {
    if (taskTextController.text.isNotEmpty) {
      int userId = authController.currentUserId.value;
      String date = selectedDate.value.isEmpty ? 'اليوم' : selectedDate.value;
      
      await DatabaseHelper.instance.addTask(
        userId,
        selectedCategoryForNewTask.value,
        taskTextController.text,
        date,
      );
      
      taskTextController.clear();
      selectedDate.value = '';
      refreshData();
    }
  }

  void prepareEdit(TaskModel task) {
    editingTask = task;
    taskTextController.text = task.title;
    selectedDate.value = task.date == 'اليوم' ? '' : task.date;
    selectedCategoryForNewTask.value = task.category;
  }

  void updateTask() async {
    if (taskTextController.text.isNotEmpty && editingTask != null) {
      String date = selectedDate.value.isEmpty ? 'اليوم' : selectedDate.value;
      await DatabaseHelper.instance.updateTask(
        editingTask!.id!,
        selectedCategoryForNewTask.value,
        taskTextController.text,
        date,
      );
      taskTextController.clear();
      selectedDate.value = '';
      editingTask = null;
      refreshData();
    }
  }

  void toggleTaskStatus(int index) async {
    var task = filteredTasks[index];
    int newStatus = task.isDone ? 0 : 1;
    await DatabaseHelper.instance.updateTaskStatus(task.id!, newStatus);
    refreshData();
  }

  void deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);
    refreshData();
  }

  void addCategory(String name) async {
    if (name.isNotEmpty) {
      int userId = authController.currentUserId.value;
      await DatabaseHelper.instance.addCategory(userId, name);
      refreshData();
    }
  }

  void deleteCategory(int index) async {
    var category = categories[index];
    if (category['id'] != null) {
      await DatabaseHelper.instance.deleteCategory(category['id']);
      refreshData();
    }
  }

  void updateCategory(int index, String newName) async {
    var category = categories[index];
    String oldName = category['name'];
    if (newName.isNotEmpty && category['id'] != null) {
      await DatabaseHelper.instance.updateCategory(category['id'], oldName, newName);
      if (selectedCategory.value == oldName) {
        selectedCategory.value = newName;
      }
      refreshData();
    }
  }

  int getTaskCount(String categoryName) {
    if (categoryName == 'جميع القوائم') return tasks.length;
    if (categoryName == 'انتهى') return tasks.where((t) => t.isDone).length;
    return tasks.where((t) => t.category == categoryName).length;
  }

  Future<void> chooseDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedDate.value = DateFormat('yyyy-MM-dd').format(picked);
    }
  }
}
