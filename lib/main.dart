import 'package:flutter/material.dart';
import 'package:gadget_manager/app.dart';
import 'package:gadget_manager/core/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const App());
}
