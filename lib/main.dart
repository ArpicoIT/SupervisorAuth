import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/DatabaseHelper.dart';
import 'package:supervisor_auth/Pages/indexPage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  DatabaseHelper db = DatabaseHelper();
  await db.database;

  ConfigAP.sharedPreferences = await SharedPreferences.getInstance();

  // Request storage permission **and wait for user**
  bool granted = await requestStoragePermission();
  if (!granted) {
    debugPrint("Storage permission denied! Exiting app.");
    return; // or handle gracefully
  }

  runApp(const MyApp());
}

Future<bool> requestStoragePermission() async {
  if (Platform.isAndroid) {
    // Android 11+ (API 30+)
    if (await Permission.manageExternalStorage.isGranted) return true;
    final statusManage = await Permission.manageExternalStorage.request();
    if (statusManage.isGranted) return true;

    // Android 10 and below (API 29 or less)
    if (await Permission.storage.isGranted) return true;
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  return true;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ConfigAP.appName,
      home: IndexPage(),
    );
  }
}