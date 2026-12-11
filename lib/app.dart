import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohe_center/config/app_theme.dart';
import 'package:mohe_center/config/router.dart';
import 'package:mohe_center/widgets/window/window_frame.dart';

class MoheCenter extends ConsumerWidget {
  const MoheCenter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return FluentApp.router(
      title: 'Mohe Center',
      themeMode: ThemeMode.light,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      builder: (context, child) => WindowFrame(child: child!),
    );
  }
}