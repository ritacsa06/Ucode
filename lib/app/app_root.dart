import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/app/main_app.dart';

// ignore: library_private_types_in_public_api
final GlobalKey<_AppRootState> appRootKey = GlobalKey<_AppRootState>();

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  Key _providerScopeKey = UniqueKey();

  void resetProviders() {
    setState(() {
      _providerScopeKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ProviderScope(key: _providerScopeKey, child: const MyApp());
  }
}

void resetAppProviders() {
  appRootKey.currentState?.resetProviders();
}
