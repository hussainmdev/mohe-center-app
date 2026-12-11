import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:window_manager/window_manager.dart';

import 'app.dart';
import 'config/env.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!Env.isComplete) {
    throw StateError(
      'Missing configuration. Run with --dart-define-from-file=.env',
    );
  }
  if (Platform.isWindows) {
    await windowManager.ensureInitialized();
    final defaultSize = const Size(1280, 800);
    final minSize = const Size(1024, 600);
    final windowOptions = WindowOptions(
      size: defaultSize,
      minimumSize: minSize,
      center: true,
      title: "Mohe Center",
      titleBarStyle: TitleBarStyle.hidden,
    );
    await windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );
  runApp(ProviderScope(child: const MoheCenter()));
}
