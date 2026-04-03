import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final currentLanguageProvider = StateProvider<Future<PostgrestList>>((ref) async {
  final supabase = Supabase.instance.client;

  final data = await supabase.from('levels').select().order('id', ascending: true);

  return data;
});