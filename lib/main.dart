
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Flutter App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: HomeScreen.blue,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color blue = Color(0xFF1515E8);
  static const Color background = Color(0xFFF8F8FF);
  static const Color lightBlue = Color(0xFFE8E8FF);

  // HAMBURGER MENU
  Widget buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: background,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 150,
            color: blue,
            padding: const EdgeInsets.all(20),
            alignment: Alignment.bottomLeft,
            child: const Text(
              'My Flutter App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 15),
          const ListTile(
            leading: Icon(Icons.home_outlined, color: blue),
            title: Text('Home'),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline, color: blue),
            title: Text('About'),
          ),
        ],
      ),
    );
  }

  // CHAT POPUP - CENTER
  void showChat(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          alignment: Alignment.center,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: SizedBox(
            width: 420,
            height: 500,
            child: Column(
              children: [
                // CHAT HEADER
                Container(
                  height: 65,
                  decoration: const BoxDecoration(
                    color: blue,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.chat,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Chat Support',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // CHAT BODY
                const Expanded(
                  child: Center(
                    child: Text(
                      'Welcome! How can we help you?',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF292929),
                      ),
                    ),
                  ),
                ),

                // MESSAGE INPUT
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: blue,
                          width: 1.5,
                        ),
                      ),
                      suffixIcon: const Icon(
                        Icons.send,
                        color: blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // USER PROFILE POPUP
  void showProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          alignment: Alignment.topRight,
          insetPadding: const EdgeInsets.only(
            top: 65,
            right: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: SizedBox(
            width: 260,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: lightBlue,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: blue,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'User Name',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'user@email.com',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const Divider(height: 25),
                  const ListTile(
                    leading: Icon(
                      Icons.person_outline,
                      color: blue,
                    ),
                    title: Text('My Profile'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const ListTile(
                    leading: Icon(
                      Icons.settings_outlined,
                      color: blue,
                    ),
                    title: Text('Settings'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Close',
                      style: TextStyle(color: blue),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      // LEFT NAVIGATION DRAWER
      drawer: buildDrawer(context),

      // TOP BAR
      appBar: AppBar(
        backgroundColor: blue,
        elevation: 0,
        toolbarHeight: 70,
        automaticallyImplyLeading: false,
        titleSpacing: 0,

        title: Row(
          children: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white,
                  size: 29,
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
            const SizedBox(width: 5),
            const Text(
              'My Flutter App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        // PROFILE BUTTON
        actions: [
          IconButton(
            icon: const Icon(
              Icons.person,
              color: Color(0xFF9999FF),
              size: 26,
            ),
            onPressed: () => showProfile(context),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // MAIN BODY
      body: Stack(
        children: [
          const Center(
            child: Text(
              'Welcome to My Flutter App!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w400,
                color: Color(0xFF292329),
              ),
            ),
          ),

          // FLOATING CHAT BUTTON
          Positioned(
            right: 16,
            bottom: 8,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: blue,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.20),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.message,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => showChat(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
