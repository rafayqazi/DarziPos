import 'package:flutter_riverpod/flutter_riverpod.dart';

final appSessionProvider = NotifierProvider<AppSessionController, bool>(
  AppSessionController.new,
);

class AppSessionController extends Notifier<bool> {
  @override
  bool build() => false;

  void signIn() => state = true;

  void signOut() => state = false;
}
