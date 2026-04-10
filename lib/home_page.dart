import 'package:flutter/material.dart';
import 'login_page.dart';
import 'calculator_page.dart';
import 'dart:async';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String timeString = "";
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timeString = _formatTime(DateTime.now());
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) => _getTime());
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _getTime() {
    final now = DateTime.now();
    setState(() {
      timeString = _formatTime(now);
    });
  }

  String _formatTime(DateTime time) {
    return "${time.hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')}:"
        "${time.second.toString().padLeft(2, '0')}";
  }

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Selamat pagi, ${widget.username}";
    } else if (hour >= 12 && hour < 15) {
      return "Selamat siang, ${widget.username}";
    } else if (hour >= 15 && hour < 18) {
      return "Selamat sore, ${widget.username}";
    } else {
      return "Selamat malam, ${widget.username}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            // GREETING
            Text(
              getGreeting(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // JAM
            Text(
              "Jam sekarang: $timeString",
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 20),

            // KALKULATOR
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => const CalculatorPage(),
                ),
              ),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calculate, size: 40),
                    SizedBox(height: 10),
                    Text("Kalkulator"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
