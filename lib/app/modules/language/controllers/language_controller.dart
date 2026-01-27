import 'package:get/get.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_screens.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_service.dart';

class LanguageController extends GetxController {
 @override
  void onInit() {
    AnalyticsService.instance.logEvent(AnalyticsScreens.language); 
    super.onInit();
  }
}
