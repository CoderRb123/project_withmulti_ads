import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:project_withmulti_ads/features/home_screen/presentation/home_view.dart';
import 'package:project_withmulti_ads/features/splash_screen/presentation/splash_view.dart';

part 'app_router.g.dart';

@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashView();
  }
}

@TypedGoRoute<HomeRoute>(path: '/home')
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeView();
  }
}
