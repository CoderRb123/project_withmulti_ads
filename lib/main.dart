import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:multi_ads/Helpers/SetupHelper.dart';
import 'package:project_withmulti_ads/features/app_configrations/app_configrations.dart';
import 'package:project_withmulti_ads/services/routes/app_router.dart';
import "package:common_interface/Utils/Urls.dart" show Urls;
import 'package:project_withmulti_ads/services/routes/router_instance.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Urls().baseUrl = "https://panel.dicedreamsrewards.com/public/api/";
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends HookConsumerWidget with GlobalLoader {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final baseTheme = ThemeData.dark(useMaterial3: true);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      builder: setLoaderBuilder,
      theme: baseTheme.copyWith(
        scaffoldBackgroundColor: Color(0xFF050505),
      ),
      routerConfig: router,
    );
  }
}
