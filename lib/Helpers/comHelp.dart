import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Pages/homePage.dart';
import 'package:supervisor_auth/Pages/loginPage.dart';
import 'package:supervisor_auth/Pages/signupPage.dart';
import 'package:supervisor_auth/Pages/indexPage.dart';

Widget backButton(context, onTap) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(left: 0, top: 10, bottom: 10),
            child: Icon(Icons.keyboard_arrow_left,
                color: Color(ConfigAP.colorCode4)),
          ),
          const Text('Back',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500))
        ],
      ),
    ),
  );
}

Widget divider(textVal) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: <Widget>[
        const SizedBox(
          width: 20,
        ),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(
              thickness: 1,
            ),
          ),
        ),
        Text(textVal),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(
              thickness: 1,
            ),
          ),
        ),
        const SizedBox(
          width: 20,
        ),
      ],
    ),
  );
}

Widget accountLabel(context, isLogin) {
  return InkWell(
    onTap: () {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  isLogin ? const LoginPage() : const SignUpPage()));
    },
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(15),
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            isLogin ? 'Already have an account ?' : 'Don\'t have an account ?',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(
            width: 10,
          ),
          Text(
            isLogin ? 'Login' : 'Download',
            style: TextStyle(
                color: Color(ConfigAP.colorCode2),
                fontSize: 13,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    ),
  );
}

Future<bool?> showToast(msg, bool isError) {
  return Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor:
          isError ? Color(ConfigAP.colorCode3) : Color(ConfigAP.colorCode2),
      textColor: Color(ConfigAP.colorCode6),
      fontSize: 16.0);
}

// Function to show AlertDialog with QR code
showQRCodeDialog(BuildContext context, String qrData, String posText) {
  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.5), // Dark overlay
    builder: (_) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Center(
          child: Container(
            width:
                MediaQuery.of(context).size.width * 0.8, // 80% of screen width
            height: MediaQuery.of(context).size.height *
                0.6, // 50% of screen height
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  posText,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(ConfigAP.colorCode8),
                  ),
                ),
                QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 300,
                  // QR size inside dialog
                  backgroundColor: Color(ConfigAP.colorCode6),
                  foregroundColor: Color(ConfigAP.colorCode4),
                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                ),
                const Text("Scan this QR code to Auth the data."),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(ConfigAP.colorCode6),
                    foregroundColor: Color(ConfigAP.colorCode7),
                    side: BorderSide(
                      color: Color(ConfigAP.colorCode7),
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12), // Rounded corners
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// showDialog(
//   context: context,
//   barrierColor: Colors.black.withOpacity(0.5), // Dark overlay
//   builder: (BuildContext context) {
//     return BackdropFilter(
//       filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), // Blur effect
//       child: AlertDialog(
//         title: Text(posText),
//         content: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(posText),
//               // QRImageView widget displaying the QR code
//               QrImageView(
//                 data: qrData,
//                 version: QrVersions.auto,
//                 errorCorrectionLevel: QrErrorCorrectLevel.H,
//                 backgroundColor: Colors.transparent,
//                 foregroundColor: Colors.black,
//                 size: 250.0,
//               ),
//               const Text("Scan this QR code to Auth the data.")
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//             },
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   },
// );
// }
