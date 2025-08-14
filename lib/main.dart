import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/DatabaseHelper.dart';
import 'package:supervisor_auth/Pages/indexPage.dart';

import 'Pages/homePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  DatabaseHelper db = DatabaseHelper();
  await db.database;

  ConfigAP.sharedPreferences = await SharedPreferences.getInstance();

  runApp(const MyApp());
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

// class QRGeneratorScreen extends StatefulWidget {
//   const QRGeneratorScreen({super.key});
//
//   @override
//   _QRGeneratorScreenState createState() => _QRGeneratorScreenState();
// }
//
// class _QRGeneratorScreenState extends State<QRGeneratorScreen> {
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Supervisor Auth'),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: <Color>[Color(ConfigAP.colorCode4), Color(ConfigAP.colorCode1)]),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _controller,
//               decoration: const InputDecoration(
//                 labelText: 'Enter data for QR Code',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {});
//               },
//               child: const Text('Supervisor Auth'),
//             ),
//             const SizedBox(height: 20),
//             _controller.text.isNotEmpty
//                 ? QrImageView(
//                     data: _controller.text,
//                     version: QrVersions.auto,
//                     embeddedImage: AssetImage('assets/images/arpico.png'),
//                     size: 200.0,
//                   )
//                 : Container(),
//           ],
//         ),
//       ),
//     );
//   }
// }
