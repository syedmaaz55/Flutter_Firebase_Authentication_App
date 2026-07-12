import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebaselogin/screens/home.dart';
import 'package:firebaselogin/screens/login.dart';
import 'package:flutter/material.dart';

class AuthSession extends StatelessWidget {
   AuthSession({super.key});
FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _auth.authStateChanges(), 
      builder: (context,Snapshot){
        if(!Snapshot.hasData){
          return loginScreen();

        }else{
          return HomeScreen();
        }

      }
      
      );
  }
}