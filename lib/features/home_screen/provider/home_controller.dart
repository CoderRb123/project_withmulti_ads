


import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:project_withmulti_ads/features/home_screen/data/home_state.dart';


final homeStateController = NotifierProvider<HomeController, HomeState>(
  () => HomeController(),
);

class HomeController extends Notifier<HomeState> {
  @override
  HomeState build() {
    return HomeState();
  }

}