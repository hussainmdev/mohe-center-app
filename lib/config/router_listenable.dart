import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohe_center/providers/auth_state_provider.dart';

class RouterListenable extends ChangeNotifier {
  final Ref ref;

  RouterListenable(this.ref) {
    ref.listen(authStateProvider, (_, _) {
      notifyListeners();
    });
  }
}
