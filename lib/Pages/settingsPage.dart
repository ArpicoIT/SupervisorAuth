import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/comHelp.dart';
import 'package:supervisor_auth/Widgets/genTextFormField.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _minutesController = TextEditingController();
  late TextEditingController _posCountController = TextEditingController();
  late TextEditingController _ftpIp = TextEditingController();
  late TextEditingController _ftpPort = TextEditingController();
  late TextEditingController _ftpUser = TextEditingController();
  late TextEditingController _ftpPaswd = TextEditingController();

  late TextEditingController _httpIp = TextEditingController();
  late TextEditingController _httpPort = TextEditingController();

  bool _isFTPEnabled = false;
  bool _isHTTPEnabled = false;

  @override
  void initState() {
    super.initState();

    String no = ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos).toString().isEmpty
        ? "10"
        : ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos).toString();

    String min = ConfigAP.sharedPreferences!.get(ConfigAP.minutes) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.minutes).toString().isEmpty
        ? "2"
        : ConfigAP.sharedPreferences!.get(ConfigAP.minutes).toString();

    String ip = ConfigAP.sharedPreferences!.get(ConfigAP.ftpIp) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.ftpIp).toString().isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.ftpIp).toString();

    String port = ConfigAP.sharedPreferences!.get(ConfigAP.ftpPort) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.ftpPort).toString().isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.ftpPort).toString();

    String user = ConfigAP.sharedPreferences!.get(ConfigAP.ftpUser) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.ftpUser).toString().isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.ftpUser).toString();

    String passwd =
        ConfigAP.sharedPreferences!.get(ConfigAP.ftpPaswd) == null ||
                ConfigAP.sharedPreferences!
                    .get(ConfigAP.ftpPaswd)
                    .toString()
                    .isEmpty
            ? ""
            : ConfigAP.sharedPreferences!.get(ConfigAP.ftpPaswd).toString();

    String httpIp = ConfigAP.sharedPreferences!.get(ConfigAP.httpIp) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.httpIp).toString().isEmpty
        ? "192.168.1.241"
        : ConfigAP.sharedPreferences!.get(ConfigAP.httpIp).toString();

    String httpPort =
        ConfigAP.sharedPreferences!.get(ConfigAP.httpPort) == null ||
                ConfigAP.sharedPreferences!
                    .get(ConfigAP.httpPort)
                    .toString()
                    .isEmpty
            ? "8080"
            : ConfigAP.sharedPreferences!.get(ConfigAP.httpPort).toString();

    _posCountController = TextEditingController(text: no);
    _minutesController = TextEditingController(text: min);

    _ftpIp = TextEditingController(text: ip);
    _ftpPort = TextEditingController(text: port);
    _ftpUser = TextEditingController(text: user);
    _ftpPaswd = TextEditingController(text: passwd);

    _httpIp = TextEditingController(text: httpIp);
    _httpPort = TextEditingController(text: httpPort);

    if (ip.isNotEmpty) {
      setState(() {
        _isFTPEnabled = true;
      });
    }

    if (httpIp.isNotEmpty) {
      setState(() {
        _isHTTPEnabled = true;
      });
    }
  }

  Widget _saveButton() {
    return InkWell(
      onTap: () async {
        if (!_isFTPEnabled) {
          _ftpIp.clear();
          _ftpPort.clear();
          _ftpUser.clear();
          _ftpPaswd.clear();
        }

        if (!_isHTTPEnabled) {
          _httpIp.clear();
          _httpPort.clear();
        }

        if (_formKey.currentState?.validate() == true) {
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.noOfPos, _posCountController.text);
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.minutes, _minutesController.text);

          //FTP
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.ftpIp, _ftpIp.text);
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.ftpPort, _ftpPort.text);
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.ftpUser, _ftpUser.text);
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.ftpPaswd, _ftpPaswd.text);

          //HTTP
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.httpIp, _httpIp.text);
          await ConfigAP.sharedPreferences
              ?.setString(ConfigAP.httpPort, _httpPort.text);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Settings saved!')),
          );
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 13),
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
                colors: [
                  Color(ConfigAP.colorCode1),
                  Color(ConfigAP.colorCode2)
                ])),
        child: Text(
          'Save Settings',
          style: TextStyle(fontSize: 20, color: Color(ConfigAP.colorCode6)),
        ),
      ),
    );
  }

  Widget _clearButton() {
    return InkWell(
      onTap: () async {
        await ConfigAP.sharedPreferences?.remove(ConfigAP.noOfPos);

        _minutesController.clear();
        _posCountController.clear();

        _ftpClear();
        _httpClear();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fields cleared')),
        );
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          border: Border.all(color: Color(ConfigAP.colorCode1), width: 2),
        ),
        child: Text(
          'Clear Fields',
          style: TextStyle(fontSize: 20, color: Color(ConfigAP.colorCode2)),
        ),
      ),
    );
  }

  _ftpClear() async {
    await ConfigAP.sharedPreferences?.remove(ConfigAP.ftpIp);
    await ConfigAP.sharedPreferences?.remove(ConfigAP.ftpPort);
    await ConfigAP.sharedPreferences?.remove(ConfigAP.ftpUser);
    await ConfigAP.sharedPreferences?.remove(ConfigAP.ftpPaswd);

    _ftpIp.clear();
    _ftpPort.clear();
    _ftpUser.clear();
    _ftpPaswd.clear();

    setState(() {
      _isFTPEnabled = false;
    });
  }

  _httpClear() async {
    await ConfigAP.sharedPreferences?.remove(ConfigAP.httpIp);
    await ConfigAP.sharedPreferences?.remove(ConfigAP.httpPort);

    _httpIp.clear();
    _httpPort.clear();

    setState(() {
      _isHTTPEnabled = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            GenTextFormField(
                controller: _posCountController,
                labelText: 'No Of Pos Machines',
                inputType: TextInputType.number),

            GenTextFormField(
                controller: _minutesController,
                labelText: 'Interval Minutes',
                inputType: TextInputType.number),

            SwitchListTile(
              title: const Text('Enable FTP'),
              value: _isFTPEnabled,
              onChanged: (bool value) {
                setState(() {
                  _isFTPEnabled = value; // Update state
                  _isHTTPEnabled = false;
                });

                if (!_isFTPEnabled) {
                  _ftpClear();
                }
              },
              secondary: Icon(
                _isFTPEnabled ? Icons.cloud_sync : Icons.close,
              ),
              activeColor: Color(ConfigAP.colorCode1),
              // Color of the switch when it's on
              inactiveTrackColor: Color(ConfigAP.colorCode1),
              // Track color when off
              inactiveThumbColor:
                  Color(ConfigAP.colorCode6), // Thumb color when off
            ),
            // Conditional TextFields based on the switch state
            if (_isFTPEnabled) ...[
              GenTextFormField(
                  controller: _ftpIp,
                  labelText: 'Server IP Address',
                  inputType: TextInputType.number),
              GenTextFormField(
                  controller: _ftpPort,
                  labelText: 'Server Port',
                  inputType: TextInputType.number),
              GenTextFormField(
                  controller: _ftpUser,
                  labelText: 'User Name',
                  inputType: TextInputType.text),
              GenTextFormField(
                  controller: _ftpPaswd,
                  labelText: 'Password',
                  inputType: TextInputType.text),
            ],
            const SizedBox(height: 10.0),
            SwitchListTile(
              title: const Text('Enable HTTP'),
              value: _isHTTPEnabled,
              onChanged: (bool value) {
                setState(() {
                  _isHTTPEnabled = value; // Update state
                  _isFTPEnabled = false;
                });

                if (!_isHTTPEnabled) {
                  _httpClear();
                }
              },
              secondary: Icon(
                _isHTTPEnabled ? Icons.http : Icons.close,
              ),
              activeColor: Color(ConfigAP.colorCode1),
              // Color of the switch when it's on
              inactiveTrackColor: Color(ConfigAP.colorCode1),
              // Track color when off
              inactiveThumbColor:
                  Color(ConfigAP.colorCode6), // Thumb color when off
            ),
            // Conditional TextFields based on the switch state
            if (_isHTTPEnabled) ...[
              GenTextFormField(
                  controller: _httpIp,
                  labelText: 'Server IP Address',
                  inputType: TextInputType.number),
              GenTextFormField(
                  controller: _httpPort,
                  labelText: 'Server Port',
                  inputType: TextInputType.number),
            ],
            const SizedBox(height: 10.0),
            _saveButton(),
            const SizedBox(height: 10.0),
            _clearButton(),
            const SizedBox(height: 50.0),
            Center(
              child: Text(
                  "Version: ${ConfigAP.sharedPreferences?.getString(ConfigAP.versionNo)}",
                  style: const TextStyle(fontSize: 15, color: Colors.black38)),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // _sbuController.dispose();
    _minutesController.dispose();
    _posCountController.dispose();
    super.dispose();
  }
}
