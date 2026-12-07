import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';

class ContactMap extends StatefulWidget {
  const ContactMap({super.key});

  @override
  State<ContactMap> createState() => _ContactMapState();
}

class _ContactMapState extends State<ContactMap> {
  WebViewController? _controller;

  @override
  void initState() {
    super.initState();
    if (WebViewPlatform.instance != null) {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.white)
        ..loadRequest(Uri.parse(SantoriniCatalog.mapEmbedUrl));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller != null) {
      return WebViewWidget(controller: controller);
    }
    return Container(
      color: SantoriniTheme.softTint,
      alignment: Alignment.center,
      child: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_on_rounded,
              size: 44,
              color: SantoriniTheme.primaryBlue,
            ),
            SizedBox(height: 8),
            Text(
              'Santorini Coffee Lounge',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: SantoriniTheme.primaryBlue,
              ),
            ),
            SizedBox(height: 4),
            Text('km 4 Rte Lafrane, Sfax', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
