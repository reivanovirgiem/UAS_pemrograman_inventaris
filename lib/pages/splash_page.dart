import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard_page.dart';
import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 2),
      checkLogin,
    );
  }

  Future<void> checkLogin() async {

    final prefs =
        await SharedPreferences.getInstance();

    final isLogin =
        prefs.getBool("is_login") ?? false;

    if (!mounted) return;

    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder: (_) => isLogin

            ? const DashboardPage()

            : const LoginPage(),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

            colors: [

              Color(0xff0F172A),

              Color(0xff111827),

              Color(0xff1E293B),

            ],

          ),

        ),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Container(

              width: 110,

              height: 110,

              decoration: BoxDecoration(

                color: const Color(0xff2563EB),

                borderRadius:
                    BorderRadius.circular(28),

              ),

              child: const Icon(

                Icons.inventory_2,

                color: Colors.white,

                size: 60,

              ),

            ),

            const SizedBox(height: 30),

            const Text(

              "InventoryKU",

              style: TextStyle(

                fontSize: 34,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 8),

            const Text(

              "Sistem Inventaris Barang Kampus",

              style: TextStyle(

                color: Colors.grey,

              ),

            ),

            const SizedBox(height: 45),

            const CircularProgressIndicator(),

          ],

        ),

      ),

    );

  }

}