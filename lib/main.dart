import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:office_furniture_store_app/src/controller/office_furniture_controller.dart';
import 'dart:ui' show PointerDeviceKind;
import 'package:office_furniture_store_app/src/view/screen/intro_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(OfficeFurnitureController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
      ),
      home: IntroScreen(),
      theme: ThemeData(fontFamily: 'Poppins', brightness: Brightness.light),
    );
  }
}
