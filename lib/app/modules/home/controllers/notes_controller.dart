import 'package:get/get.dart';
import '../../../data/services/supabase_service.dart';

class NotesController extends GetxController {
  final SupabaseService _service = SupabaseService();
  final notes = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes.value = await _service.getNotes();
  }

  Future<void> addNote(String title) async {
    await _service.addNote(title);
    loadNotes();
  }

  Future<void> deleteNote(String title) async {
    await _service.deleteNote(title);
    loadNotes();
  }
}
