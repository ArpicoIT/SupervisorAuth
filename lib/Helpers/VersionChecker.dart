import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Config/ConfigAP.dart';

class VersionChecker {
  late String SERVER_PATH = "http://";
  late String SAVE_DIRECTORY_PATH = "/storage/emulated/0/BackupSF/Apps";
  late String SERVER_URL = "";
  late String CURRENT_VERSION = "";
  late String LATEST_VERSION = "";
  late String APP_FOLDER_NAME = "";
  late String APP_NAME = "";

  static const platform = MethodChannel('apk_installer');

  Future<void> checkForUpdate(BuildContext context) async {
    String httpIp = ConfigAP.sharedPreferences!.get(ConfigAP.httpIp) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.httpIp).toString().isEmpty
        ? "192.168.1.241"
        : ConfigAP.sharedPreferences!.get(ConfigAP.httpIp).toString();

    String httpPort =
        ConfigAP.sharedPreferences!.get(ConfigAP.httpPort) == null ||
                ConfigAP.sharedPreferences!
                    .get(ConfigAP.httpPort)
                    .toString()
                    .isEmpty
            ? "8080"
            : ConfigAP.sharedPreferences!.get(ConfigAP.httpPort).toString();

    SERVER_PATH += "$httpIp:$httpPort/";

    // 1. Get current app version
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    CURRENT_VERSION = packageInfo.version;
    APP_NAME = packageInfo.appName;

    SAVE_DIRECTORY_PATH += "/$APP_NAME";
    SERVER_URL = "$SERVER_PATH/$APP_NAME/version.json";

    try {
      // 2. Fetch version.json from server
      final response = await http.get(Uri.parse(SERVER_URL));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        LATEST_VERSION = data["latest_version"];

        // 3. Compare versions
        if (CURRENT_VERSION != LATEST_VERSION) {
          if (!context.mounted) return;
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (ctx) {
              return AlertDialog(
                title: const Text("Update Available"),
                content: Text(
                  "$APP_NAME New version $LATEST_VERSION is available.\n\nChangelog:\n${data["changelog"]}",
                ),
                actions: [
                  TextButton(
                    child: const Text("Update"),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _downloadAndInstall(context);
                    },
                  ),
                ],
              );
            },
          );
        }
      }
    } catch (e) {
      debugPrint("Error checking update: $e");
    }
  }

  Future<void> _downloadAndInstall(BuildContext context) async {
    double progress = 0.0;
    void Function(void Function())? dialogSetState;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            dialogSetState = setState; // capture the setState
            return AlertDialog(
              title: Text("$APP_NAME\nDownloading Update"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LinearProgressIndicator(value: progress),
                  const SizedBox(height: 10),
                  Text("${(progress * 100).toStringAsFixed(0)}%"),
                ],
              ),
            );
          },
        );
      },
    );

    try {
      final filePath = '$SAVE_DIRECTORY_PATH/$LATEST_VERSION';
      final apkUrl = '$SERVER_PATH$APP_NAME/$LATEST_VERSION.apk';

      Directory(SAVE_DIRECTORY_PATH).createSync(recursive: true);

      final dio = Dio();

      await dio.download(
        apkUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1 && dialogSetState != null) {
            progress = received / total;
            dialogSetState!(() {}); // rebuild dialog
          }
        },
      );
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();

      await platform.invokeMethod("installApk", {"filePath": filePath});

      checkApkInstalled(filePath);
    } catch (e) {
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
          const SnackBar(content: Text("Download failed: APK Not Found")));
      debugPrint(e as String?);
    }
  }

  void checkApkInstalled(String filePath) {
    const interval = Duration(seconds: 5);

    Timer.periodic(interval, (t) async {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      if (packageInfo.version == LATEST_VERSION) {
        // APK installed successfully
        t.cancel(); // stop the timer
        debugPrint("App updated to version ${packageInfo.version}");
      } else {
        debugPrint("Still not updated");
        // Optionally, you can trigger install again if needed
        await platform.invokeMethod("installApk", {"filePath": filePath});
      }
    });
  }
}
