import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavItems {
  static const home = 1;
  static const settings = 2;
  static const profile = 3;
}

class BottomNavNotifier extends Notifier<int> {
  @override
  int build() {
    return BottomNavItems.home;
  }

  void setPage(int index) {
    state = index;
  }
}

final providerOfBottomNav = NotifierProvider<BottomNavNotifier, int>(
  () => BottomNavNotifier(),
);
