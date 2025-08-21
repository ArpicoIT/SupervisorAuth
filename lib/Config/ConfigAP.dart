import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigAP {
  static const String appName = "Supervisor Auth Management";
  static const String appSName = "SupervisorAuth";

  static SharedPreferences? sharedPreferences;

  static String dbNAme = "supervisor.db";
  static String tableUser = "users";
  static String tableLogger = "logger";

  static String backupDirPath = '/storage/emulated/0/BackupSF/BackupDB';
  // static String backupDirPath = "/sdcard/BackupSF/BackupDB/";

  static String sbuCode = "sbuCode";
  static String locCode = "locCode";
  static String userId = "userId";
  static String userName = "userName";
  static String userEmail = "userEmail";
  static String userPhone = "userPhone";
  static String userPaswd = "userPaswd";

  static String rowId = "rowId";
  static String userComment = "userComment";

  static String noOfPos = "noOfPos";
  static String minutes = "minutes";

  static String versionNo = "versionNo";

  static String ftpIp = "ftpIp";
  static String ftpPort = "ftpPort";
  static String ftpUser = "ftpUser";
  static String ftpPaswd = "ftpPaswd";

  static String httpIp = "httpIp";
  static String httpPort = "httpPort";

  static int colorCode1 = 0xFF81B3FF; //Gradient Col1
  static int colorCode2 = 0xFF1A2B85; //Gradient Col2
  static int colorCode3 = 0xa5ff0000; //Error
  static int colorCode4 = 0xFF000000; //Black
  static int colorCode5 = 0xFF1A2B85; //Bottom Navigation
  static int colorCode6 = 0xFFFFFFFF; //White
  static int colorCode7 = 0xFF3585ff; //White
  static int colorCode8 = 0xFFF36F21; //White
}
