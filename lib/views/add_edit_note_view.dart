import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';

class AddEditNoteView extends StatelessWidget {
  final int? index;
  final NoteController controller = Get.find();

  AddEditNoteView({this.index});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(
      text: index != null ? controller.notes[index!].title : "",
    );
    final contentController = TextEditingController(
      text: index != null ? controller.notes[index!].content : "",
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          index == null ? "Add Note" : "Edit Note",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Title",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: "Enter note title",
                  prefixIcon: const Icon(Icons.title_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                ),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              Text(
                "Content",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: contentController,
                decoration: InputDecoration(
                  hintText: "Enter note content",
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 80),
                    child: Icon(Icons.description_outlined),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  alignLabelWithHint: true,
                ),
                maxLines: 6,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    final content = contentController.text.trim();
            
                    if (title.isEmpty || content.isEmpty) {
                      Get.snackbar(
                        "Error",
                        "Please fill all fields",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Theme.of(context).colorScheme.error,
                        colorText: Colors.white,
                      );
                      return;
                    }
            
                    if (index == null) {
                      controller.addNote(title, content);
                    } else {
                      controller.updateNote(index!, title, content);
                    }
            
                    Get.back();
                  },
                  child: Text(
                    index == null ? "Save Note" : "Update Note",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
