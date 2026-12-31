import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:get/get.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/resources/manager_strings.dart';
import 'package:todo/core/services/hive_service.dart';

class AddTaskController extends GetxController {
  AddTaskController({this.task})
    : titleController = TextEditingController(text: task?.title),
      descController = TextEditingController(text: task?.description),
      selectedDate = task?.dateTime;

  final TaskModel? task;
  final HiveService _hive = Get.find<HiveService>();
  final TextEditingController titleController;
  final TextEditingController descController;

  DateTime? selectedDate;
  bool isSaving = false;

  bool get isEditing => task != null;

  void onSelectDateTime() {
    DatePicker.showDateTimePicker(
      Get.context!,
      showTitleActions: true,
      minTime: isEditing ? null : DateTime.now(),
      currentTime: selectedDate,
      onConfirm: (date) {
        selectedDate = date;
        update();
      },
    );
  }

  Future<bool> addTask() async {
    if (isSaving || titleController.text.trim().isEmpty) return false;

    final savedTask = TaskModel(
      title: titleController.text.trim(),
      description: descController.text.trim(),
      dateTime: selectedDate,
    );

    isSaving = true;
    update();
    try {
      final existingTask = task;
      if (existingTask == null) {
        await _hive.addTask(savedTask);
      } else {
        await _hive.updateTask(existingTask, savedTask);
      }
      return true;
    } catch (_) {
      Get.snackbar(ManagerStrings.actionFailed, ManagerStrings.pleaseTryAgain);
      return false;
    } finally {
      isSaving = false;
      if (!isClosed) update();
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    super.onClose();
  }
}
