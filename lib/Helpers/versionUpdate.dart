import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ftpconnect/ftpconnect.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:intl/intl.dart';

class VersionUpdate {
  final String host = "192.168.1.28";
  final int port = 64000;
  final String user = "mobile";
  final String pass = "Mobile#456";
  final String fileDownloadPath = "/MobileAppRelease/SupervisorAuth";

  BuildContext context;
  FTPConnect? ftpConnect;

  VersionUpdate(this.context);

  Future<void> getVersion() async {
    ftpConnect =
        FTPConnect(host, port: port, user: user, pass: pass, timeout: 30);

    try {
      await ftpConnect!.connect();
      await ftpConnect!.changeDirectory('/MobileAppRelease/SupervisorAuth');

      List<FTPEntry> files = await ftpConnect!.listDirectoryContent();

      for (var file in files) {
        if (file.name.endsWith(".apk")) {
          double curVersion =
              double.parse("1.0"); // replace with current app version
          double newVersion = double.parse(file.name.replaceAll(".apk", ""));
          String lastUpdDate = DateFormat("yyyy-MM-dd")
              .format(file.modifyTime ?? DateTime.now());
          String updateSize = (file.size! / (1024 * 1024)).toStringAsFixed(2);

          if (curVersion < newVersion) {
            _showUpdateDialog(
                curVersion, newVersion, lastUpdDate, updateSize, file.name);
          }
        }
      }
    } catch (e) {
      debugPrint("FTP error: $e");
    } finally {
      await ftpConnect?.disconnect();
    }
  }

  void _showUpdateDialog(double curVersion, double newVersion, String date,
      String size, String fileName) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:
            const Text("Version Update", style: TextStyle(color: Colors.blue)),
        content: Text("Current Version: $curVersion\n"
            "New Version: $newVersion\n"
            "Updated Date: $date\n"
            "Size: $size MB\n\n"
            "Please update before login."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _downloadVersion(fileName);
            },
            child: const Text("Update"),
          )
        ],
      ),
    );
  }

  Future<void> _downloadVersion(String fileName) async {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      Directory dir = await getExternalStorageDirectory() ??
          await getApplicationDocumentsDirectory();
      String savePath = "${dir.path}/$fileName";

      File file = File(savePath);
      bool success =
          await ftpConnect!.downloadFile("$fileDownloadPath/$fileName", file);

      Navigator.pop(context); // close progress dialog

      if (success) {
        OpenFile.open(savePath); // This will prompt APK install on Android
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Download failed")),
        );
      }
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      await ftpConnect?.disconnect();
    }
  }
}
