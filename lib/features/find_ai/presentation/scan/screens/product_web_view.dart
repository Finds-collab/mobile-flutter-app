import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

class ProductWebView extends StatefulWidget {
  const ProductWebView({required this.productUrl, super.key});

  final String productUrl;

  @override
  State<ProductWebView> createState() => _ProductWebViewState();
}

class _ProductWebViewState extends State<ProductWebView> {
  final GlobalKey webViewKey = GlobalKey();

  InAppWebViewController? webViewController;
  InAppWebViewSettings settings = InAppWebViewSettings(
    isInspectable: kDebugMode,
    iframeAllowFullscreen: true,
    javaScriptEnabled: true,
  );

  PullToRefreshController? pullToRefreshController;

  String url = '';
  String pageTitle = '';
  double progress = 0;
  bool canGoBack = false;
  bool canGoForward = false;

  @override
  void initState() {
    super.initState();
    url = widget.productUrl;

    pullToRefreshController = kIsWeb ||
            ![TargetPlatform.iOS, TargetPlatform.android]
                .contains(defaultTargetPlatform)
        ? null
        : PullToRefreshController(
            settings: PullToRefreshSettings(
              color: AppColors.iconLemon,
            ),
            onRefresh: () async {
              if (defaultTargetPlatform == TargetPlatform.android) {
                await webViewController?.reload();
              } else if (defaultTargetPlatform == TargetPlatform.iOS) {
                await webViewController?.loadUrl(
                  urlRequest:
                      URLRequest(url: await webViewController?.getUrl()),
                );
              }
            },
          );
  }

  @override
  void dispose() {
    webViewController?.dispose();
    super.dispose();
  }

  String _getDomainFromUrl(String urlString) {
    try {
      final uri = Uri.parse(urlString);
      return uri.host.replaceAll('www.', '');
    } catch (e) {
      return urlString;
    }
  }

  Future<void> _shareUrl() async {
    try {
      await Share.share(
        url,
        subject: pageTitle.isNotEmpty ? pageTitle : 'Check this out!',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to share: $e'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _checkNavigationState() async {
    if (webViewController != null) {
      final canBack = await webViewController!.canGoBack();
      final canForward = await webViewController!.canGoForward();
      if (mounted) {
        setState(() {
          canGoBack = canBack;
          canGoForward = canForward;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(
            Icons.close,
            color: AppColors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            if (pageTitle.isNotEmpty)
              AppText(
                text: pageTitle.length > 30
                    ? '${pageTitle.substring(0, 30)}...'
                    : pageTitle,
                size: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            else
              AppText(
                text: _getDomainFromUrl(url),
                size: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
            ),
            AppText(
              text: _getDomainFromUrl(url),
              size: 11,
              color: AppColors.grey2,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          // Back button
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: canGoBack ? AppColors.black : AppColors.grey1,
              size: 20,
            ),
            onPressed: canGoBack
                ? () async {
                    await webViewController?.goBack();
                    _checkNavigationState();
                  }
                : null,
          ),
          // Forward button
          IconButton(
            icon: Icon(
              Icons.arrow_forward_ios,
              color: canGoForward ? AppColors.black : AppColors.grey1,
              size: 20,
            ),
            onPressed: canGoForward
                ? () async {
                    await webViewController?.goForward();
                    _checkNavigationState();
                  }
                : null,
          ),
          // Share button
          IconButton(
            icon: const Icon(
              Icons.share_outlined,
              color: AppColors.black,
              size: 22,
            ),
            onPressed: _shareUrl,
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            InAppWebView(
              key: webViewKey,
              initialSettings: settings,
              pullToRefreshController: pullToRefreshController,
              initialUrlRequest: URLRequest(
                url: WebUri(widget.productUrl),
              ),
              onWebViewCreated: (controller) async {
                webViewController = controller;
                _checkNavigationState();
              },
              onLoadStart: (controller, url) {
                setState(() {
                  this.url = url.toString();
                });
              },
              onLoadStop: (controller, url) async {
                pullToRefreshController?.endRefreshing();
                final title = await controller.getTitle();
                if (mounted) {
                  setState(() {
                    this.url = url.toString();
                    pageTitle = title ?? '';
                  });
                  _checkNavigationState();
                }
              },
              onReceivedError: (controller, request, error) {
                pullToRefreshController?.endRefreshing();
                if (mounted) {
                  _checkNavigationState();
                }
              },
              onProgressChanged: (controller, progress) {
                if (progress == 100) {
                  pullToRefreshController?.endRefreshing();
                }
                if (mounted) {
                setState(() {
                  this.progress = progress / 100;
                });
                }
              },
              onUpdateVisitedHistory: (controller, url, isReload) async {
                if (mounted) {
                setState(() {
                  this.url = url.toString();
                });
                  _checkNavigationState();
                }
              },
              onConsoleMessage: (controller, consoleMessage) {
                if (kDebugMode) {
                  print('WebView Console: ${consoleMessage.message}');
                }
              },
            ),
            // Progress indicator at the top
            if (progress < 1.0)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: LinearProgressIndicator(
                value: progress,
                  minHeight: 2,
                  backgroundColor: AppColors.grey1,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.iconLemon,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
