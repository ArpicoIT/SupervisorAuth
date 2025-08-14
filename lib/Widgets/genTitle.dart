import 'package:flutter/material.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';

class GenTitle extends StatelessWidget {
  final bool isWhiteBg;

  const GenTitle({super.key, required this.isWhiteBg});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,

      text: TextSpan(
          text: 'Supervisor',
          style: TextStyle(
              color: isWhiteBg
                  ? Color(ConfigAP.colorCode2)
                  : Color(ConfigAP.colorCode2),
              fontSize: 30,
              fontWeight: FontWeight.bold),
          children: [
            TextSpan(
              text: ' Auth',
              style: TextStyle(
                color: isWhiteBg
                    ? Color(ConfigAP.colorCode8)
                    : Color(ConfigAP.colorCode8),
                fontSize: 30,
                fontStyle: FontStyle.italic,
              ),
            ),
            TextSpan(
              text: ' Management',
              style: TextStyle(
                  color: isWhiteBg
                      ? Color(ConfigAP.colorCode7)
                      : Color(ConfigAP.colorCode6),
                  fontSize: 25),
            ),
          ]),
    );
  }
}
