import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/features/add_tasks/add_task_controller.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_strings.dart';
import 'package:todo/core/dialogs/error_dialog.dart';
import 'package:todo/core/dialogs/success_dialog.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/widgets/text_field.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key, this.task});

  final TaskModel? task;

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  Future<void> _saveTask(AddTaskController controller) async {
    if (controller.titleController.text.trim().isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => errorDialog(
          onPressed: () => Navigator.of(dialogContext).pop(),
          message: ManagerStrings.someFieldsRequired,
        ),
      );
      return;
    }

    final saved = await controller.addTask();
    if (!saved || !mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => successDialog(
        onPressed: () => Navigator.of(dialogContext).pop(),
        message: controller.isEditing
            ? ManagerStrings.taskAdded
            : ManagerStrings.thanksAddingTask,
      ),
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: ManagerColors.primaryColor,
        iconTheme: const IconThemeData(color: ManagerColors.primaryTextColor),
        title: Text(
          widget.task == null
              ? ManagerStrings.addTask
              : ManagerStrings.editTask,
          style: TextStyle(color: ManagerColors.primaryTextColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GetBuilder<AddTaskController>(
          init: AddTaskController(task: widget.task),
          builder: (controller) {
            return Column(
              children: [
                MainTextField(
                  controller: controller.titleController,
                  hint: "Title",
                  label: "Title",
                ),

                const SizedBox(height: 15),

                MainTextField(
                  controller: controller.descController,
                  hint: "Description",
                  label: "Description",
                  maxLines: 3,
                ),

                const SizedBox(height: 15),

                OutlinedButton.icon(
                  onPressed: controller.onSelectDateTime,
                  icon: Icon(
                    Icons.calendar_month,
                    color: ManagerColors.primaryColor,
                  ),
                  label: Text(
                    controller.selectedDate == null
                        ? "Pick Date & Time"
                        : controller.selectedDate.toString().substring(0, 16),
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 25),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ManagerColors.primaryColor,
                    ),
                    onPressed: controller.isSaving
                        ? null
                        : () => _saveTask(controller),
                    child: const Text(
                      "Save",
                      style: TextStyle(color: ManagerColors.primaryTextColor),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
