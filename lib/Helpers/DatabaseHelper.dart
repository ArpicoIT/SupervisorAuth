import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/hashAlgorithm.dart';
import 'package:supervisor_auth/Model/User.dart';

class DatabaseHelper {
  // Create a singleton instance
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static Database? _database;

  String backupDirPath = ConfigAP.backupDirPath;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Get the path to the database file
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, ConfigAP.dbNAme);

    // Open the database and create it if it doesn't exist
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(''' CREATE TABLE IF NOT EXISTS ${ConfigAP.tableUser}
        (
        ${ConfigAP.sbuCode} VARCHAR(5),
        ${ConfigAP.locCode} VARCHAR(6),
        ${ConfigAP.userId} VARCHAR(16),
        ${ConfigAP.userName} VARCHAR(50),
        ${ConfigAP.userEmail} VARCHAR(50),
        ${ConfigAP.userPhone} VARCHAR(30),
        ${ConfigAP.userPaswd} VARCHAR(50),
        PRIMARY KEY (${ConfigAP.sbuCode},${ConfigAP.locCode},${ConfigAP.userId})
        ) ''');

        await db.execute(''' CREATE TABLE IF NOT EXISTS ${ConfigAP.tableLogger} 
        (
        ${ConfigAP.rowId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${ConfigAP.userComment} VARCHAR(200)
        ) ''');
      },
    );
  }

  // Insert (Create)
  Future<int> insertItem(Map<String, dynamic> user) async {
    var dbClient = await database;
    return await dbClient.insert(ConfigAP.tableUser, user);
  }

  // Retrieve (Read)
  Future<User?> getUsersById(String userID, String password) async {
    var dbClient = await database;

    String pswd = hashMD5(password);

    List<Map> maps = await dbClient.query(ConfigAP.tableUser,
        columns: [
          ConfigAP.sbuCode,
          ConfigAP.locCode,
          ConfigAP.userId,
          ConfigAP.userName,
          ConfigAP.userEmail,
          ConfigAP.userPhone,
          ConfigAP.userPaswd
        ],
        where: '${ConfigAP.userId} = ? and ${ConfigAP.userPaswd} = ? ',
        whereArgs: [userID, pswd]);
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    var dbClient = await database;
    return await dbClient.query(ConfigAP.tableUser);
  }

  // Update
  Future<int> updateItem(String sbuCode, String locCode, String userId,
      Map<String, dynamic> user) async {
    var dbClient = await database;
    return await dbClient.update(ConfigAP.tableUser, user,
        where:
            '${ConfigAP.sbuCode}=?, ${ConfigAP.locCode}=?, ${ConfigAP.userId}=?',
        whereArgs: [sbuCode, locCode, userId]);
  }

  // Delete
  Future<int> deleteItem(String sbuCode, String locCode, String userId) async {
    var dbClient = await database;
    return await dbClient.delete(ConfigAP.tableUser,
        where:
            '${ConfigAP.sbuCode}=?, ${ConfigAP.locCode}=?, ${ConfigAP.userId}=?',
        whereArgs: [sbuCode, locCode, userId]);
  }

  Future<String?> backupDatabase() async {
    String strResult = "";

    try {
      String backupFilePath = "";
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      String dbPath = join(documentsDirectory.path, ConfigAP.dbNAme);

      File originalDbFile = File(dbPath);
      if (await originalDbFile.exists()) {
        await createDirectoryIfNotExists(backupDirPath);
        backupFilePath = '$backupDirPath/${ConfigAP.dbNAme}';

        // Copy the file
        File originalFile = File(dbPath);
        await originalFile.copy(backupFilePath);
        strResult = 'Backup created at: $backupFilePath';
      } else {
        strResult = 'Original database does not exist.';
      }
    } catch (e) {
      strResult = 'Backup failed: $e';
    }

    if (kDebugMode) {
      print(strResult);
    }
    return strResult;
  }

  Future<String?> restoreDatabase() async {
    String strResult = "";
    try {
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      String dbPath = join(documentsDirectory.path, ConfigAP.dbNAme);

      // Copy the backup file to the original database path
      File backupFile = File("$backupDirPath/${ConfigAP.dbNAme}");
      File dbFile = File(dbPath);

      if (await backupFile.exists()) {
        await dbFile.writeAsBytes(await backupFile.readAsBytes(), flush: true);
        strResult = 'Database restored successfully.';
      } else {
        strResult = 'File Not Found.';
      }
    } catch (e) {
      strResult = 'Restore failed: $e';
    }

    if (kDebugMode) {
      print(strResult);
    }
    return strResult;
  }

}

Future<void> createDirectoryIfNotExists(String directoryPath) async {
  final directory = Directory(directoryPath);
  if (!await directory.exists()) {
    await directory.create(recursive: true);
    if (kDebugMode) {
      print('Directory created: $directoryPath');
    }
  } else {
    if (kDebugMode) {
      print('Directory already exists: $directoryPath');
    }
  }
}
