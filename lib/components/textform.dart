import 'package:flutter/material.dart';

class Textform extends StatelessWidget {
  const Textform({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.prefixIcon,
    required this.controller,
    this.validator,
  });

  final String hintText;
  final bool obscureText;
  final Icon prefixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        //onChanged: (text) {
        //print(text);
        //},
        controller: controller,
        validator: validator,
        autofocus: true,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: prefixIcon,
          hintStyle: TextStyle(color: Colors.black, fontSize: 13),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
        ),
      ),
    );
  }
}
