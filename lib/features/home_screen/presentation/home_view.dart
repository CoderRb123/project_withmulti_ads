

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../provider/home_controller.dart';

class HomeView extends HookConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final state = ref.watch(homeStateController);
    final stateMethods = ref.read(homeStateController.notifier);
    return const Scaffold(
      body: Center(child: Text("Home View")),
    );
  }
}
