import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import '../models/coffee_product.dart';

class ContactMap extends StatelessWidget {
  const ContactMap({super.key});

  static const String _viewType = 'santorini-coffee-map';

  static final bool _registered = _registerMapView();

  static bool _registerMapView() {
    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => web.HTMLIFrameElement()
        ..src = SantoriniCatalog.mapEmbedUrl
        ..style.border = '0'
        ..style.width = '100%'
        ..style.height = '100%'
        ..allowFullscreen = true
        ..setAttribute('loading', 'lazy')
        ..referrerPolicy = 'strict-origin-when-cross-origin',
    );
    return true;
  }

  @override
  Widget build(BuildContext context) {
    _registered;
    return const HtmlElementView(viewType: _viewType);
  }
}
