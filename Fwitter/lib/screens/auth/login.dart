import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fwitter/screens/auth/forget_password.dart';
import 'package:fwitter/screens/home/homepage.dart';

import '../helpers/helper.dart';

class LogIn extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return LogInState();
  }
}

class LogInState extends State<LogIn> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.blue),
        title: Center(child: Text("Login")),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomInputField(hint: "Enter email",isPassword: false, isEmail: true,),
              SizedBox(height: 30),
              CustomInputField(hint: "Enter password", isPassword: true, isEmail: false,),
              SizedBox(height: 35),
              CustomButton(
                text: "Login",
                builder: (context) => HomePage(),
              ),
              SizedBox(height: 60),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return PasswordForget();
                      },
                    ),
                  );
                },
                child: Text(
                  "Forget password?",
                  style: TextStyle(color: Colors.blue, fontSize: 16),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Divider(
                  color: Colors.grey, // Line color
                  thickness: 1, // Line thickness
                ),
              ),
              SizedBox(height: 30),
              //sign in with google
              Container(
                height: 50,
                width: 280,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/google-logo.png",
                        width: 25,
                        height: 25,
                      ),
                      SizedBox(width: 20),
                      Text(
                        "Continue with Google",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

