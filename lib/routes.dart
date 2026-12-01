import 'package:flutter/material.dart';

import 'home_page.dart';
import 'pages/calculs.page.dart';
import 'pages/media.page.dart';
import 'pages/ui-one.dart';

class AppRoutes {
  static const home = '/';
  static const calculs = '/calculs';
  static const media = '/media';
  static const ui = '/ui';

  static final Map<String, WidgetBuilder> routes = {
    home: (_) => const MyHomePage(),
    calculs: (_) => const CalculsPage(),
    media: (_) => const Media(),
    ui: (_) => const UiOnePage(),
  };
}
