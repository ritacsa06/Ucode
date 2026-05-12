import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/app/app_root.dart';
import 'package:ucode/view/register/register_view.dart';
import 'google_fonts_test_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  await Supabase.initialize(
    url: 'https://nsbybhsdlmdmfexdilww.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5zYnliaHNkbG1kbWZleGRpbHd3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM5NDA2NzgsImV4cCI6MjA4OTUxNjY3OH0.OB7L9cOZLhjf14i_aWBhgK5UnRECt4yKn1-qllO-GtY',
  );

  runApp(AppRoot(key: appRootKey));
}