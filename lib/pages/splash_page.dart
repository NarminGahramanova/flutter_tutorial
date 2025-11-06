import 'package:flutter/material.dart';
import 'package:mansur_ders/pages/login_pages.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 5),(){
     Navigator.of(context).pushReplacementNamed('login');
      //Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginPage()));
    });
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      body: Center(

        child: CircularProgressIndicator(color: Colors.teal,),

      ),
    );
  }
}
