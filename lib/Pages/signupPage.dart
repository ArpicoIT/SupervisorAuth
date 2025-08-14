import 'package:flutter/material.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/DatabaseHelper.dart';
import 'package:supervisor_auth/Helpers/comHelp.dart';
import 'package:supervisor_auth/Pages/loginPage.dart';
import 'package:supervisor_auth/Widgets/bezierContainer.dart';
import 'package:supervisor_auth/Widgets/genTextFormField.dart';
import '../Widgets/genTitle.dart';
import 'indexPage.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key, this.title});

  final String? title;

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController useridController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  DatabaseHelper dbHelper = DatabaseHelper();

  Widget _submitButton() {
    return InkWell(
      onTap: () async {
        String? strResult = await dbHelper.restoreDatabase();
        if (strResult != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(strResult)));

          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const LoginPage()));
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
          'Download Now',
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
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -MediaQuery.of(context).size.height * .15,
              right: -MediaQuery.of(context).size.width * .4,
              child: const BezierContainer(),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: height * .2),
                    const GenTitle(isWhiteBg: true),
                    const SizedBox(
                      height: 50,
                    ),
                    // GenTextFormField(
                    //     controller: useridController,
                    //     obscureText: false,
                    //     labelText: 'User ID',
                    //     inputType: TextInputType.text),
                    // GenTextFormField(
                    //     controller: passwordController,
                    //     obscureText: true,
                    //     labelText: 'Password',
                    //     inputType: TextInputType.text),
                    const SizedBox(
                      height: 20,
                    ),
                    _submitButton(),
                    const SizedBox(height: 20),
                    divider('or'),
                    SizedBox(height: height * .055),
                    accountLabel(context, true),
                  ],
                ),
              ),
            ),
            Positioned(top: 40, left: 0, child: backButton(context,(){
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const IndexPage()));
            })),
          ],
        ),
      ),
    );
  }
}
