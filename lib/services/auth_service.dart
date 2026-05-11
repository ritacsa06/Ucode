import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  Future<void> signOut() async {
    final supabase = Supabase.instance.client;
    await supabase.auth.signOut();
  }
}
