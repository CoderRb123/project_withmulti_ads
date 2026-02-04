import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../provider/splash_controller.dart';

class SplashView extends HookConsumerWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(splashProvider);
    final stateMethods = ref.read(splashProvider.notifier);
    final isMounted = context.mounted;

    useEffect(() {
      if (isMounted) {
        stateMethods.initMultiAds(context, homeRoute: "/home");
      }
      return null;
    }, []);
    return Scaffold(body: Center(child: Text("Splash View")));
  }
}
