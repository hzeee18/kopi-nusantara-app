import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavController extends StateNotifier<int> {
  NavController() : super(0);

  void changeTab(int index) {
    state = index;
  }
}
