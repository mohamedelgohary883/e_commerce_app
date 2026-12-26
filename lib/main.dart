import 'package:e_commerce_app/app/app.dart';
import 'package:e_commerce_app/app/di/injection.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const ECommerceApp());
}
