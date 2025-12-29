import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<String>> getNotes() async {
    final response = await _client.from('notes').select().order('created_at');

    return response.map<String>((e) => e['title'] as String).toList();
  }

  Future<void> addNote(String title) async {
    await _client.from('notes').insert({'title': title});
  }

  Future<void> deleteNote(String title) async {
    await _client.from('notes').delete().eq('title', title);
  }
}
