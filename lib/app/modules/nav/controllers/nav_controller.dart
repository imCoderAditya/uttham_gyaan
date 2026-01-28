import 'package:get/get.dart';
import 'package:uttham_gyaan/app/modules/home/views/home_view.dart';
import 'package:uttham_gyaan/app/modules/mycourse/views/mycourse_view.dart';
import 'package:uttham_gyaan/app/modules/profile/views/profile_view.dart';
import 'package:uttham_gyaan/app/modules/wallet/views/wallet_view.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_screens.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_service.dart'
    show AnalyticsService;

class NavController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  final page = [HomeView(), MycourseView(), WalletView(), ProfileView()];

  @override
  void onInit() {
    AnalyticsService.instance.logEvent(AnalyticsScreens.nav);
    super.onInit();
  }
}
