import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/exercises_model.dart';

final exercisesProvider = FutureProvider<ExercisesModel>((ref) async {
  final supabase = Supabase.instance.client;


});