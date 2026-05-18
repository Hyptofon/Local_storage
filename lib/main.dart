import 'package:flutter/material.dart';

import 'app_bootstrap.dart';

Future<void> main() async {
  final app = await AppBootstrap.build();

  runApp(app);
}
