import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class _LocalFontHttpClient extends http.BaseClient {
  _LocalFontHttpClient(this._fontBytes);

  final List<int> _fontBytes;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    return http.StreamedResponse(
      Stream<List<int>>.value(_fontBytes),
      200,
      request: request,
      headers: const {'content-type': 'font/ttf'},
    );
  }
}

void configureGoogleFontsForIntegrationTests() {
  if (kIsWeb) {
    return;
  }

  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  if (flutterRoot == null || flutterRoot.isEmpty) {
    return;
  }

  final fontFile = File(
    '$flutterRoot/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf',
  );
  if (!fontFile.existsSync()) {
    return;
  }

  GoogleFonts.config.allowRuntimeFetching = true;
  GoogleFonts.config.httpClient = _LocalFontHttpClient(
    fontFile.readAsBytesSync(),
  );
}
