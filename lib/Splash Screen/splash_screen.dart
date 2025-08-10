import 'dart:async';

import 'package:e_wallet/SignUP/signup_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignupScreen()),
      );
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Image(
        fit: BoxFit.cover,
        image: NetworkImage(
          "https://media.istockphoto.com/id/2173185400/photo/futuristic-cyborg-avatar-standing-in-empty-futuristic-corridor.jpg?s=2048x2048&w=is&k=20&c=PM_Vbpefk_N7_kxzfIEgn00h1m5uni-WE_j88R1tV4I=",
        ),
      ),
    );
  }
}
