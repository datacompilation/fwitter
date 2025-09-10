import 'package:flutter/material.dart';
import 'package:fwitter/screens/auth/login.dart';

import '../helpers/helper.dart';

class SignUp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return SignUpState();
  }
}

class SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.blue),
        title: Center(child: Text("Sign up")),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomInputField(hint: "Name", isPassword: false, isEmail: false),
              SizedBox(height: 20),
              CustomInputField(
                hint: "Enter email",
                isPassword: false,
                isEmail: true,
              ),
              SizedBox(height: 20),
              CustomInputField(
                hint: "Enter password",
                isPassword: true,
                isEmail: false,
              ),
              SizedBox(height: 20),
              CustomInputField(
                hint: "Confirm password",
                isPassword: true,
                isEmail: false,
              ),
              SizedBox(height: 20),
              CustomButton(
                text: "Sign up",
                builder: (context) => LogIn(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
