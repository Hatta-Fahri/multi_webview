import 'package:flutter/material.dart';
import 'pages/google_page.dart';
import 'pages/flutter_page.dart';
import 'pages/github_page.dart';
import 'pages/polmed_page.dart'; // <-- 1. IMPORT FILE BARU

void main() {
  runApp(MyWebApp());
}

class MyWebApp extends StatefulWidget {
  @override
  _MyWebAppState createState() => _MyWebAppState();
}

class _MyWebAppState extends State<MyWebApp> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    GooglePage(),
    FlutterPage(),
    GithubPage(),
    PolmedPage(), // <-- 2. TAMBAHKAN PAGE BARU KE LIST
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multi WebView Flutter',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Multi WebView'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        // Kita akan ganti body ini dengan IndexedStack
        // agar status halaman tetap terjaga
        body: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
          
          // Tambahkan type: BottomNavigationBarType.fixed
          // agar 4 item bisa muat dan terlihat
          type: BottomNavigationBarType.fixed, 

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Google',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.code),
              label: 'Flutter',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.cloud),
              label: 'GitHub',
            ),
            // 3. TAMBAHKAN ITEM NAVIGASI BARU
            BottomNavigationBarItem(
              icon: Icon(Icons.school), // Contoh ikon
              label: 'Polmed',
            ),
          ],
        ),
      ),
    );
  }
}