import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/controller/auth_controller.dart';
import 'package:provider_practice/views/home_page.dart';
import 'package:provider_practice/views/login_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, value, child){
      if(value.isLoggedIn){
        return HomePage();
      }
      else {
        return LoginPage(); 
      }
    });
  }
}