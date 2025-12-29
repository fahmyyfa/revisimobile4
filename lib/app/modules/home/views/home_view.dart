import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/controllers/theme_controller.dart';
import '../controllers/todo_controller.dart';
import '../controllers/notes_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final todoController = Get.put(TodoController());
    final notesController = Get.put(NotesController());
    final textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terang Bulan'),
        actions: [
          Obx(() {
            return IconButton(
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              onPressed: themeController.toggleTheme,
            );
          }),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              '☁️ Notes Cloud (Supabase)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(labelText: 'Tambah Note'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.cloud_upload),
                  onPressed: () {
                    if (textController.text.isNotEmpty) {
                      notesController.addNote(textController.text);
                      textController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: notesController.notes.length,
                itemBuilder: (context, index) {
                  final note = notesController.notes[index];
                  return ListTile(
                    title: Text(note),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        notesController.deleteNote(note);
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
