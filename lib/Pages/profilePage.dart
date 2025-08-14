import 'package:flutter/material.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _sbu = "", _location = "", _name = "", _email = "", _phone = "";

  @override
  void initState() {
    super.initState();

    _sbu = ConfigAP.sharedPreferences!.get(ConfigAP.sbuCode) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.sbuCode).toString().isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.sbuCode).toString();
    _location = ConfigAP.sharedPreferences!.get(ConfigAP.locCode) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.locCode).toString().isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.locCode).toString();
    _name = ConfigAP.sharedPreferences!.get(ConfigAP.userName) == null ||
            ConfigAP.sharedPreferences!
                .get(ConfigAP.userName)
                .toString()
                .isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.userName).toString();
    _email = ConfigAP.sharedPreferences!.get(ConfigAP.userEmail) == null ||
            ConfigAP.sharedPreferences!
                .get(ConfigAP.userEmail)
                .toString()
                .isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.userEmail).toString();
    _phone = ConfigAP.sharedPreferences!.get(ConfigAP.userPhone) == null ||
            ConfigAP.sharedPreferences!
                .get(ConfigAP.userPhone)
                .toString()
                .isEmpty
        ? ""
        : ConfigAP.sharedPreferences!.get(ConfigAP.userPhone).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              child: const CircleAvatar(
                  radius: 100.0,
                  backgroundImage: AssetImage("assets/images/user.png")),
            ),
          ),
          const SizedBox(height: 16.0),
          _buildProfileField(
            icon: Icons.location_city,
            label: _sbu.isEmpty ? 'Sbu' : _sbu,
          ),
          _buildProfileField(
            icon: Icons.location_on,
            label: _location.isEmpty ? 'Location' : _location,
          ),
          _buildProfileField(
            icon: Icons.person,
            label: _name.isEmpty ? 'Name' : _name,
          ),
          _buildProfileField(
            icon: Icons.email,
            label: _email.isEmpty ? 'Email' : _email,
          ),
          _buildProfileField(
            icon: Icons.phone,
            label: _phone.isEmpty ? 'Phone' : _phone,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileField({required IconData icon, required String label}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Icon(icon, size: 50.0),
        title: Text(
          label,
          style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
