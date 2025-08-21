import 'package:flutter/material.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/DatabaseHelper.dart';
import 'package:supervisor_auth/Helpers/comHelp.dart';
import 'package:supervisor_auth/Model/User.dart';
import 'package:supervisor_auth/Widgets/bezierContainer.dart';
import 'package:supervisor_auth/Widgets/genTextFormField.dart';
import 'homePage.dart';
import '../Widgets/genTitle.dart';
import 'indexPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key, this.title}) : super(key: key);

  final String? title;

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController useridController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  DatabaseHelper databaseHelper = DatabaseHelper();

  Widget _submitButton() {
    return InkWell(
      onTap: () async {
        if (_formKey.currentState?.validate() == true) {
          String userid = useridController.text;
          String password = passwordController.text;

            User? user = await databaseHelper.getUsersById(userid, password);
            if (user != null) {
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.sbuCode, user.sbuCode);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.locCode, user.locCode);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.userId, user.userId);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.userName, user.userName);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.userEmail, user.userEmail);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.userPhone, user.userPhone);
              await ConfigAP.sharedPreferences
                  ?.setString(ConfigAP.userPaswd, user.userPaswd);

              showToast(
                  "Login Success: ${ConfigAP.sharedPreferences!.get(ConfigAP.userName)}",
                  false);

              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const HomePage()));
            } else {
              showToast("Invalid User Name Or Password.", true);
            }
          // }
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 15),
        alignment: Alignment.center,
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
              colors: [Color(ConfigAP.colorCode1), Color(ConfigAP.colorCode2)]),
        ),
        child: Text(
          'Login',
          style: TextStyle(fontSize: 20, color: Color(ConfigAP.colorCode6)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        body: SizedBox(
      height: height,
      child: Form(
        key: _formKey,
        child: Stack(
          children: <Widget>[
            Positioned(
                top: -height * .15,
                right: -MediaQuery.of(context).size.width * .4,
                child: const BezierContainer()),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: height * .2),
                    const GenTitle(isWhiteBg: true),
                    const SizedBox(height: 50),
                    GenTextFormField(
                        controller: useridController,
                        obscureText: false,
                        labelText: 'User ID',
                        inputType: TextInputType.text),
                    GenTextFormField(
                        controller: passwordController,
                        obscureText: true,
                        labelText: 'Password',
                        inputType: TextInputType.text),
                    const SizedBox(height: 20),
                    _submitButton(),
                    const SizedBox(height: 20),
                    divider('or'),
                    // _facebookButton(),
                    SizedBox(height: height * .055),
                    accountLabel(context, false),
                    Center(
                      child: Text(
                          "Version: ${ConfigAP.sharedPreferences?.getString(ConfigAP.versionNo)}",
                          style: const TextStyle(
                              fontSize: 15, color: Colors.black38)),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
                top: 40,
                left: 0,
                child: backButton(context, () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const IndexPage()));
                })),
          ],
        ),
      ),
    ));
  }
}
