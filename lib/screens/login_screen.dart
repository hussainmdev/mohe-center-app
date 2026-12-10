import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mohe_center/providers/auth_form_state_provider.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final closeCallback = useState<void Function()?>(() {});
    ref.listen(authFormStateProvider.select((state) => state.errorMessage), (
      _,
      current,
    ) {
      if (current != null) {
        closeCallback.value?.call();
        closeCallback.value = null;
        displayInfoBar(
          context,
          builder: (context, close) {
            closeCallback.value = close;
            return InfoBar.error(
              title: const Text('Failed to login'),
              onClose: close,
            );
          },
          duration: const Duration(seconds: 5),
        );
      }
    });
    final passwordError = ref.watch(
      authFormStateProvider.select((state) => state.passwordFieldError),
    );
    final isLoading = ref.watch(
      authFormStateProvider.select((state) => state.isLoading),
    );

    final theme = FluentTheme.of(context);
    final accentColor = theme.accentColor.normal;

    return ScaffoldPage(
      padding: EdgeInsets.zero,
      content: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              accentColor.withValues(alpha: 0.18),
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: Center(
          child: Container(
            width: 440,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              color: theme.cardColor,
              border: Border.all(
                color: accentColor.withValues(alpha: 0.22),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withValues(alpha: 0.14),
                  blurRadius: 28,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [accentColor, accentColor.withValues(alpha: 0.78)],
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Center(
                    child: Icon(
                      FluentIcons.lock,
                      size: 34,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Mohe Center',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter your password to sign in',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: const Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 22),
                TextBox(
                  textDirection: TextDirection.ltr,
                  placeholder: 'Password',
                  obscureText: true,
                  onChanged: (value) {
                    ref.read(authFormStateProvider.notifier).onChange(value);
                  },
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) {
                    ref.read(authFormStateProvider.notifier).login();
                  },
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: WidgetStatePropertyAll(
                    BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: theme.scaffoldBackgroundColor,
                      border: Border.all(
                        color: accentColor.withValues(alpha: 0.15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                if (passwordError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      passwordError,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 52, minWidth: 180),
                  child: FilledButton(
                    style: ButtonStyle(
                      padding: const WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    onPressed: isLoading
                        ? null
                        : () {
                            ref.read(authFormStateProvider.notifier).login();
                          },
                    child: isLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: Padding(
                              padding: EdgeInsets.all(2),
                              child: ProgressRing(),
                            ),
                          )
                        : const Text('Sign in'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
