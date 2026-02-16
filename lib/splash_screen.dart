import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  /// Check login status
Future<void> checkLogin() async {
    SharedPreferences sp=await SharedPreferences.getInstance();
    bool isLogin= sp.getBool('isLogin')??false;

    if(isLogin){
      Timer(Duration(seconds: 3), (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
      });
    }else{
      Timer(Duration(seconds: 2), (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
      });
    }
}
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "My App",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
