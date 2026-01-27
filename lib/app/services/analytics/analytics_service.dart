import 'package:facebook_app_events/facebook_app_events.dart';

class AnalyticsService {
  AnalyticsService._();

  static final AnalyticsService instance =
      AnalyticsService._();

  static final FacebookAppEvents _fb = FacebookAppEvents();

  /// 🔹 Get Anonymous ID (Debug / QA)
  Future<String?> getAnonymousId() async {
    return await _fb.getAnonymousId();
  }

  /// 🔹 Generic Event (ANY custom event)
  void logEvent(
    String name, {
    Map<String, dynamic>? parameters,
  }) {
    _fb.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  /// 🔹 Screen / Step Tracking
  void trackScreen(String screenName,
      {Map<String, dynamic>? extra}) {
    _fb.logEvent(
      name: 'screen_view',
      parameters: {
        'screen_name': screenName,
        ...?extra,
      },
    );
  }

  /// 🔹 Login
  void login({required String method, String? userId}) {
    _fb.logEvent(
      name: 'fb_mobile_login',
      parameters: {
        'method': method,
        if (userId != null) 'user_id': userId,
      },
    );
  }

  /// 🔹 Logout
  void logout({String method = 'manual'}) {
    _fb.logEvent(
      name: 'fb_mobile_logout',
      parameters: {
        'method': method,
      },
    );
  }

  /// 🔹 Button Click
  void trackButtonClick(String buttonId) {
    _fb.logEvent(
      name: 'button_clicked',
      parameters: {
        'button_id': buttonId,
      },
    );
  }

  /// 🔹 Add To Cart
  void addToCart({
    required String productId,
    required double price,
    required String currency,
  }) {
    _fb.logAddToCart(
      id: productId,
      type: 'product',
      price: price,
      currency: currency,
    );
  }

  /// 🔹 Purchase
  void purchase({
    required double amount,
    required String currency,
  }) {
    _fb.logPurchase(
      amount: amount,
      currency: currency,
    );
  }

  /// 🔹 Set User Data
  void setUserData({
    String? email,
    String? firstName,
    String? lastName,
    String? city,
    String? country,
  }) {
    _fb.setUserData(
      email: email,
      firstName: firstName,
      lastName: lastName,
      city: city,
      country: country,
    );
  }

  /// 🔹 Advertiser Tracking
  void setAdvertiserTracking(bool enabled) {
    _fb.setAdvertiserTracking(enabled: enabled);
  }
}
