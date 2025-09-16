// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:uttham_gyaan/app/core/config/theme/app_colors.dart';
import 'package:uttham_gyaan/app/core/config/theme/app_text_styles.dart';
import 'package:uttham_gyaan/app/modules/webview/controllers/webview_controller.dart';

class WebViewUi extends StatefulWidget {
  final String? url;
  final String? title;

  const WebViewUi({super.key, this.url, this.title});

  @override
  State<WebViewUi> createState() => _WebviewViewState();
}

class _WebviewViewState extends State<WebViewUi> {
  @override
  Widget build(BuildContext context) {
    final WebviewController controller = Get.put(WebviewController());
    final GlobalKey webViewKey = GlobalKey();

    InAppWebViewSettings settings = InAppWebViewSettings(
      javaScriptEnabled: true,
      supportZoom: true,
      useWideViewPort: true,
      loadWithOverviewMode: true,
      mediaPlaybackRequiresUserGesture: false,
      allowsInlineMediaPlayback: true,
    );

    PullToRefreshController? pullToRefreshController =
        kIsWeb
            ? null
            : PullToRefreshController(
              onRefresh: () async {
                controller.webViewController?.reload();
              },
            );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title ?? "",
          style: AppTextStyles.headlineMedium().copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        return Stack(
          children: [
            InAppWebView(
              key: webViewKey,
              initialUrlRequest:
                  widget.url != null && widget.url!.isNotEmpty
                      ? URLRequest(url: WebUri(widget.url!))
                      : null,
              initialSettings: settings,
              pullToRefreshController: pullToRefreshController,
              onWebViewCreated: (webController) {
                controller.webViewController = webController;
              },
              onLoadStart: (webController, url) {
                controller.setLoading(true);
              },
              onLoadStop: (webController, url) async {
                controller.setLoading(false);
                pullToRefreshController?.endRefreshing();
              },
              onLoadError: (controller, url, code, message) {
                debugPrint("Load Error: $message");
              },
            ),
            if (controller.isLoading.value)
              const Center(child: CircularProgressIndicator()),
          ],
        );
      }),
    );
  }
}
