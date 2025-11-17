import 'package:data_values/screens/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(45, 53),
            // padding: EdgeInsets.all(20),
            backgroundColor: CupertinoColors.systemCyan),
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
          }, child: Text("Show Table Data",style: TextStyle(fontSize: 22,color: Colors.black),)),
      ),
    );
  }
}