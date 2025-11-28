import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseManager {
  static final SupabaseManager instance = SupabaseManager._();
  SupabaseManager._();

  Future<void> init() async {
    await Supabase.initialize(
      url: 'https://kpebwugcennvxbhmcisi.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtwZWJ3dWdjZW5udnhiaG1jaXNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQyMzQ5MTksImV4cCI6MjA3OTgxMDkxOX0.UZK060Uoc-WrxBij7mqPGc3l95DuXeyF1rPk4eK398U',
    );
  }

  SupabaseClient get client => Supabase.instance.client;
}