import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_ads_module/NetworkModule/GoogleAds.dart';
import 'package:multi_ads/multi_ads.dart';
import 'package:project_withmulti_ads/features/app_configrations/app_configrations.dart';
import 'package:project_withmulti_ads/services/notfication/notification_service.dart';
import 'package:project_withmulti_ads/services/rating/rating_service.dart';
import 'package:unity_ads_module/NetworkModule/UnityAds.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashServices with SetupMixin {
  Future<void> registerAppService(
    BuildContext context, {
    String homeRoute = "/home",
  }) async {
    // GlobalNativeConfig().margin = EdgeInsets.zero;
    // GlobalNativeConfig().padding = EdgeInsets.zero;
    // GlobalNativeConfig().width = context.getWidth;
    // GlobalNativeConfig().height = context.getHeight * 0.35;
    final params = RegisterAppParameters(
      context: context,
      onUpdateLaunch: (url) async {
        await launchUrl(Uri.parse(url));
      },
      rewardType: rewardType,
      requiredAdNetworks: {
        NetworkType.google: GoogleAds(),
        NetworkType.unity: UnityAdsModule(),
      },
      apiKey: ApiRegister(
        iosKey: multiAdsIosKey,
        androidKey: multiAdsAndroidKey,
      ),
      appVersion: appVersion,
      onError: (message) {},
      onComplete: () async {
        await NotificationService(fullJson: GlobalAdVariables.fullJson).init();
         RatingService(fullJson: GlobalAdVariables.fullJson).init();
        context.pushReplacement(homeRoute);
      },
    );
    await registerApp(params);
  }
}
