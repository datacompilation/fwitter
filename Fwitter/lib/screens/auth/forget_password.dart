
import 'package:flutter/material.dart';
import 'package:fwitter/screens/helpers/helper.dart';

class PasswordForget extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return PasswordForgetState();
  }
}

class PasswordForgetState extends State<PasswordForget>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Forget Password")),
      ),
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: Text("Forget Password", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),)),
              SizedBox(height: 10,),
              Center(child: Text("Enter you email address below to\n receive password reset instruction", textAlign: TextAlign.justify, style: TextStyle(fontSize: 20),)),
              SizedBox(height: 50,),
              TextField(
                decoration: InputDecoration(
                    labelText: "Enter email",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1.0),
                        borderRadius: BorderRadius.circular(20)
                    )
                ),
              ),
              SizedBox(height: 35,),
              CustomButton(text: "Submit")

            ],
            ),
          )
      ),
    );
  }
}