import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/services/badges_service.dart';

final badgesServiceProvider = Provider<BadgesService>((ref) => BadgesService());

final userBadgesProvider = FutureProvider<List<BadgesModel>>((ref) async {
  final userData = await ref.watch(userDataProvider.future);
  final service = ref.read(badgesServiceProvider);

  final allBadges = await service.getAllBadges();
  final userBadges = await service.getUserBadges(userData.id);

  final unlockedIds = userBadges.map((ub) => ub.badgeId).toSet();

  return allBadges.where((b) => unlockedIds.contains(b.id)).toList();
});
