import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/user_model.dart';

final userProvider = FutureProvider.family<List<UserModel>, List<String>>((
  ref,
  userIds,
) async {
  final supabase = Supabase.instance.client;

  final data = await supabase.from('users').select().inFilter('id', userIds);

  return data.map((map) => UserModel.fromMap(map)).toList();
});
