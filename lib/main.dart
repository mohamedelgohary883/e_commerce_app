import 'package:e_commerce_app/app/app.dart';
import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(options: firebaseWebOptions);
  } else {
    await Firebase.initializeApp();
    await GoogleSignIn.instance.initialize();
  }
  await init();
  runApp(const ECommerceApp());
}
