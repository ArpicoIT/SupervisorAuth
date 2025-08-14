import 'package:supervisor_auth/Config/ConfigAP.dart';

class User {
  String sbuCode;
  String locCode;
  String userId;
  String userName;
  String userEmail;
  String userPhone;
  String userPaswd;

  User({required this.sbuCode, required this.locCode, required this.userId, required this.userName, required this.userEmail, required this.userPhone, required this.userPaswd});

  // Convert an Item to a Map
  Map<String, dynamic> toMap() {
    return {
      ConfigAP.sbuCode: sbuCode,
      ConfigAP.locCode: locCode,
      ConfigAP.userId: userId,
      ConfigAP.userName: userName,
      ConfigAP.userEmail: userEmail,
      ConfigAP.userPhone: userPhone,
      ConfigAP.userPaswd: userPaswd,
    };
  }

  // Convert a Map to an Item
  factory User.fromMap(Map<dynamic, dynamic> map) {
    return User(
      sbuCode: map['sbuCode'],
      locCode: map['locCode'],
      userId: map['userId'],
      userName: map['userName'],
      userEmail: map['userEmail'],
      userPhone: map['userPhone'],
      userPaswd: map['userPaswd'],
    );
  }
}
