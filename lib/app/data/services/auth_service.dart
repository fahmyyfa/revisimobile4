import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<AuthResponse> login(String email, String password) {
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> register(String email, String password) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;
    if (user != null) {
      await _client.from('profiles').insert({
        'id': user.id,
        'email': email,
        'role': 'user', // default
      });
    }

    return response;
  }

  Future<String> getUserRole() async {
    final user = _client.auth.currentUser;
    if (user == null) return 'guest';

    final data = await _client
        .from('profiles')
        .select('role')
        .eq('id', user.id)
        .single();

    return data['role'];
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }
}
