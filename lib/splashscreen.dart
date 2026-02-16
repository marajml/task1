import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'feature/auth/login/login.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => SplashscreenState();
}

class SplashscreenState extends State<Splashscreen> {
    static const String keylogin ="islogin";
    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3),(){
      gotoscreen();

    });

  }
  Future<void> gotoscreen()async{
      var shereperf=await SharedPreferences.getInstance();
      var islogin=await shereperf.getBool(keylogin);
      Timer(Duration(seconds: 3),(){
        if(islogin!=null){
          if(islogin){
            context.go("/home");
          }else{
            context.go('/login');
          }

        }else{
          context.go('/login');
        }
      });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircleAvatar(
          radius: 50,
          child: Icon(Icons.gpp_maybe_outlined),
        ),
      ),
    );
  }
}

