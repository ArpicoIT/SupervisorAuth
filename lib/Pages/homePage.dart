import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supervisor_auth/Config/ConfigAP.dart';
import 'package:supervisor_auth/Helpers/comHelp.dart';
import 'package:supervisor_auth/Helpers/hashAlgorithm.dart';
import 'package:supervisor_auth/Widgets/genTitle.dart';
import 'indexPage.dart';
import 'profilePage.dart';
import 'settingsPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0; // To keep track of the selected page

  // Pages for bottom navigation
  final List<Widget> _pages = [
    const DashboardScreen(), // GridView page (dashboard)
    const SettingsPage(), // Placeholder for settings
    const ProfilePage() // Placeholder for profile
  ];

  @override
  Widget build(BuildContext context) {
    Future<bool> _onWillPop() async {
      final shouldExit = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Exit App'),
          content: const Text('Do you want to exit the app?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              // Don't exit
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const IndexPage()),
                  (Route<dynamic> route) => false,
                );
              }, // Exit
              child: const Text('Yes'),
            ),
          ],
        ),
      );
      return shouldExit ?? false; // Default to not exiting
    }

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70.0,
          title: const GenTitle(isWhiteBg: false),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    Color(ConfigAP.colorCode1),
                    Color(ConfigAP.colorCode2)
                  ]),
            ),
          ),
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                onPressed: () async {
                  await ConfigAP.sharedPreferences?.clear();
                  _onWillPop();
                },
              ),
            ),
          ],
        ),
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(ConfigAP.colorCode5),
          fixedColor: Color(ConfigAP.colorCode1),
          unselectedItemColor: Color(ConfigAP.colorCode4),
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int noOfPos = ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos) == null ||
            ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos).toString().isEmpty
        ? int.parse("0")
        : int.parse(
            ConfigAP.sharedPreferences!.get(ConfigAP.noOfPos).toString());

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: noOfPos == 0 ? const WelcomePage() : PosListPage(noOfPos: noOfPos),
    );
  }
}

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  String _currentDate = '';
  String _currentTime = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _getCurrentDateTime(); // Initial call to set the current date and time

    // Set up a timer to update the time every second
    _timer = Timer.periodic(
        const Duration(seconds: 1), (Timer t) => _getCurrentDateTime());
  }

  void _getCurrentDateTime() {
    // Get current date and time
    DateTime now = DateTime.now();

    // Format date and time using intl package
    String formattedDate =
        DateFormat('yyyy-MM-dd').format(now); // e.g., 2024-09-26
    String formattedTime =
        DateFormat('hh:mm:ss a').format(now); // e.g., 10:45:30 AM

    // Update state to display formatted date and time
    setState(() {
      _currentDate = formattedDate;
      _currentTime = formattedTime;
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String userName =
        ConfigAP.sharedPreferences!.get(ConfigAP.userName).toString();

    return ListView(
      children: [
        const SizedBox(height: 50),
        const Image(
            image: AssetImage('assets/images/arpico.png'),
            height: 150,
            width: 150),
        const SizedBox(height: 20),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
              text: 'Welcome',
              style: TextStyle(
                  color: Color(ConfigAP.colorCode1),
                  fontSize: 80,
                  fontWeight: FontWeight.bold),
              children: [
                TextSpan(
                  text: '\n$userName',
                  style: TextStyle(
                    color: Color(ConfigAP.colorCode4),
                    fontSize: 40,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                TextSpan(
                  text: '\n$_currentDate',
                  style: TextStyle(
                    color: Color(ConfigAP.colorCode4),
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                TextSpan(
                  text: '- $_currentTime',
                  style: TextStyle(
                    color: Color(ConfigAP.colorCode4),
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                TextSpan(
                  text: '\n\n\n\nPlease Configure the settings first..!',
                  style: TextStyle(
                    color: Color(ConfigAP.colorCode3),
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ]),
        ),
        const SizedBox(height: 30),
        Center(
          child: Text(
              "Version: ${ConfigAP.sharedPreferences?.getString(ConfigAP.versionNo)}",
              style: const TextStyle(fontSize: 15, color: Colors.black38)),
        )
      ],
    );
  }
}

class PosListPage extends StatefulWidget {
  int noOfPos = 0;

  PosListPage({super.key, required this.noOfPos});

  @override
  State<PosListPage> createState() => _PosListPageState();
}

class _PosListPageState extends State<PosListPage> {
  String _currentDate = '';
  String _currentTime = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _getCurrentDateTime(); // Initial call to set the current date and time

    // Set up a timer to update the time every second
    _timer = Timer.periodic(
        const Duration(seconds: 1), (Timer t) => _getCurrentDateTime());
  }

  void _getCurrentDateTime() {
    // Get current date and time
    DateTime now = DateTime.now();

    // Format date and time using intl package
    String formattedDate =
        DateFormat('yyyy-MM-dd').format(now); // e.g., 2024-09-26
    String formattedTime =
        DateFormat('hh:mm:ss a').format(now); // e.g., 10:45:30 AM

    // Update state to display formatted date and time
    setState(() {
      _currentDate = formattedDate;
      _currentTime = formattedTime;
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Determine number of columns based on screen width for responsive design
    int getCrossAxisCount() {
      if (screenWidth > 1200) return 7; // Large screen (desktop)
      if (screenWidth > 800) return 6; // Medium screen (tablet)
      if (screenWidth > 600) return 5; // Small screen (large mobile)
      return 3; // Very small screen (mobile)
    }

    getIndex(index) {
      if (index.toString().length == 1) {
        return 'Pos No: 00$index';
      } else if (index.toString().length == 2) {
        return 'Pos No: 0$index';
      }
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: _currentDate,
                  style: TextStyle(
                      color: Color(ConfigAP.colorCode2),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(
                      text: ' - $_currentTime',
                      style: TextStyle(
                        color: Color(ConfigAP.colorCode3),
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ])),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: getCrossAxisCount(),
              // Adjust columns based on screen width
              crossAxisSpacing: 5.0,
              mainAxisSpacing: 5.0,
              childAspectRatio:
                  1.0, // Adjust the aspect ratio to control the size of each grid item
            ),
            itemCount: widget.noOfPos, // Example: Generating 20 grid items
            itemBuilder: (context, index) {
              var indexNo = index + 1;

              return PosListItem(
                  indexText: getIndex(indexNo).toString(),
                  onTapFun: () async {
                    var sbuCod = ConfigAP.sharedPreferences!
                        .get(ConfigAP.sbuCode)
                        .toString();
                    var locCod = ConfigAP.sharedPreferences!
                        .get(ConfigAP.locCode)
                        .toString();
                    var userid = ConfigAP.sharedPreferences!
                        .get(ConfigAP.userId)
                        .toString();
                    var minutes = int.parse(ConfigAP.sharedPreferences!
                        .get(ConfigAP.minutes)
                        .toString());

                    if (sbuCod.isNotEmpty &&
                        locCod.isNotEmpty &&
                        userid.isNotEmpty) {
                      // Get the current date and time
                      DateTime now = DateTime.now();

                      // Format the current date
                      String formattedDate =
                          DateFormat('dd/MM/yyyy').format(now);
                      if (kDebugMode) {
                        print('Current date: $formattedDate');
                      }

                      // Get the current minute
                      int currentMinute = now.minute;

                      // Calculate the remainder of the current minute divided by the time interval
                      int remainder = currentMinute % minutes;

                      // If the remainder is not 0, adjust the current minute
                      if (remainder != 0) {
                        currentMinute -= remainder;
                      }

                      var authNo = getIndex(indexNo)?.split("Pos No: ")[1];
                      String currentTime =
                          "$formattedDate ${now.hour}:$currentMinute";
                      if (kDebugMode) {
                        print(currentTime);
                      }
                      String authCode = generateAuthCode(
                          sbuCod, locCod, authNo!, currentTime);
                      if (kDebugMode) {
                        print(authCode);
                      }

                      String input =
                          "${sbuCod}_${locCod}_${authNo}_${currentTime}_${userid}_$authCode";
                      if (kDebugMode) {
                        print(input);
                      }

                      showQRCodeDialog(
                          context, input, getIndex(indexNo).toString());
                    }
                  });
            },
          ),
        ),
      ],
    );
  }
}

class PosListItem extends StatelessWidget {
  final VoidCallback onTapFun;
  final String indexText;

  const PosListItem(
      {super.key, required this.indexText, required this.onTapFun});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapFun,
      child: Container(
        decoration: BoxDecoration(
          color: Color(ConfigAP.colorCode1),
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: <Color>[
                Color(ConfigAP.colorCode1),
                Color(ConfigAP.colorCode2)
              ]),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 5),
              const Expanded(
                child: Image(
                    image: AssetImage('assets/images/pos_pc.png'),
                    height: 80,
                    width: 80),
              ),
              Text(
                indexText,
                style:
                    TextStyle(color: Color(ConfigAP.colorCode6), fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
