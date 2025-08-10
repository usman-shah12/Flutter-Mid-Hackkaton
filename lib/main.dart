import 'package:e_wallet/More/more_screen.dart';
import 'package:e_wallet/SignUP/signup_screen.dart';
import 'package:e_wallet/Splash%20Screen/splash_screen.dart';
import 'package:e_wallet/Transfer/tarsnfer_screen.dart';
import 'package:e_wallet/home/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(E_Wallet());
}

class E_Wallet extends StatelessWidget {
  const E_Wallet({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
