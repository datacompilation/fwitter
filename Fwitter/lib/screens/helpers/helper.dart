import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String hint;
  final bool isPassword;
  final bool isEmail;

  const CustomInputField({
    Key? key,
    required this.hint,
    required this.isPassword,
    this.isEmail = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
      obscureText: isPassword,
      obscuringCharacter: "*",
      decoration: InputDecoration(
        hintText: hint,
        labelText: hint,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final WidgetBuilder? builder;

  const CustomButton({Key? key, required this.text, this.builder,})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          if (builder != null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: builder!),
            );
          } else {
            // do nothing, or you can show a snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("No route assigned")),
            );
          }
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
            )
        ),
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}
