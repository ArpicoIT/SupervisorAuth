import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import '../Helpers/VersionChecker.dart';
import 'loginPage.dart';
import 'signupPage.dart';
import '../Widgets/genTitle.dart';

class IndexPage extends StatefulWidget {
  const IndexPage({super.key, this.title});

  final String? title;

  @override
  _IndexPageState createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  String version = "";

  @override
  initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      VersionChecker().checkForUpdate(context);
    });

    _loadVersion();
  }

  appVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  Future<void> _loadVersion() async {
    try {
      String currentVersion = await appVersion();

      await ConfigAP.sharedPreferences
          ?.setString(ConfigAP.versionNo, currentVersion);
      version = currentVersion;
      setState(() {});

      debugPrint("Fetched App Version: $version");
    } catch (e) {
      debugPrint("Error loading version: $e");
    }
  }

  Widget _submitButton() {
    return InkWell(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const LoginPage()));
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                  color: Color(ConfigAP.colorCode1),
                  offset: const Offset(2, 4),
                  blurRadius: 8,
                  spreadRadius: 2)
            ],
            color: Color(ConfigAP.colorCode6)),
        child: Text(
          'Login',
          style: TextStyle(fontSize: 20, color: Color(ConfigAP.colorCode2)),
        ),
      ),
    );
  }

  Widget _signUpButton() {
    return InkWell(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const SignUpPage()));
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          border: Border.all(color: Color(ConfigAP.colorCode6), width: 2),
        ),
        child: Text(
          'Download',
          style: TextStyle(fontSize: 20, color: Color(ConfigAP.colorCode6)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(5)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                    color: Color(ConfigAP.colorCode5),
                    offset: const Offset(2, 4),
                    blurRadius: 5,
                    spreadRadius: 2)
              ],
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(ConfigAP.colorCode1),
                    Color(ConfigAP.colorCode2)
                  ])),
          child: ListView(
            children: <Widget>[
              const SizedBox(height: 100),
              const Image(
                  image: AssetImage('assets/icon/ic_launcher.png'),
                  height: 200,
                  width: 200),
              const SizedBox(height: 20),
              const GenTitle(isWhiteBg: false),
              const SizedBox(
                height: 30,
              ),
              _submitButton(),
              const SizedBox(height: 20),
              _signUpButton(),
              const SizedBox(height: 25),
              Center(
                child: Text(
                    "Version: ${ConfigAP.sharedPreferences?.getString(ConfigAP.versionNo)}",
                    style:
                        const TextStyle(fontSize: 15, color: Colors.white60)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
