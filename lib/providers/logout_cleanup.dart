import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/app/app_root.dart';
import 'package:ucode/providers/all_levels_provider.dart';
import 'package:ucode/providers/all_user_languages_provider.dart';
import 'package:ucode/providers/auth_provider.dart';
import 'package:ucode/providers/avatar_selection_provider.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/providers/exercises_provider.dart';
import 'package:ucode/providers/language_provider.dart';
import 'package:ucode/providers/language_selection_provider.dart';
import 'package:ucode/providers/lives_provider.dart';
import 'package:ucode/providers/login_provider.dart';
import 'package:ucode/providers/register_provider.dart';
import 'package:ucode/providers/theory_provider.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/providers/user_progress_provider.dart';

void clearAppProvidersOnLogout(WidgetRef ref) {
  resetAppProviders();
  ref.invalidate(authStateProvider);
  ref.invalidate(userDataProvider);
  ref.invalidate(allUserLanguagesProvider);
  ref.invalidate(currentLanguageProvider);
  ref.invalidate(currentUserLevelProvider);
  ref.invalidate(allLevelsProvider);
  ref.invalidate(exercisesProvider);
  ref.invalidate(theoryProvider);
  ref.invalidate(languageProvider);
  ref.invalidate(livesProvider);
  ref.invalidate(loginProvider);
  ref.invalidate(registerProvider);
  ref.invalidate(languageSelectionProvider);
  ref.invalidate(avatarSelectionProvider);
  ref.invalidate(userProgressNotifierProvider);
}
