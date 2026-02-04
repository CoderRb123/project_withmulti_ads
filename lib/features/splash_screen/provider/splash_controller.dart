import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:project_withmulti_ads/features/splash_screen/data/splash_state.dart';
import 'package:project_withmulti_ads/features/splash_screen/services/splash_services.dart';

final splashProvider = NotifierProvider<SplashController, SplashState>(
  () => SplashController(),
);



class SplashController extends Notifier<SplashState> {
  @override
  SplashState build() {
    return SplashState();
  }

  Future<void> initMultiAds(BuildContext context,{String homeRoute = "/home"}) async {
    await SplashServices().registerAppService(context,homeRoute: homeRoute);
  }
}
