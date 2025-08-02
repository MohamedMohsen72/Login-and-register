import 'package:flutter/material.dart';
import 'package:login_app/Appcolor.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.email, required this.hintText, required this.prefixIcon,
  });

  final TextEditingController email;
  final String hintText;
  final Icon prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 15),
        child: TextField(
          controller: email,
          decoration: InputDecoration(filled: true,
            fillColor: Color(0xffF2F2F2),
            hintText:hintText,
            border: OutlineInputBorder(
    borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Appcolor.primary)),prefixIcon: prefixIcon

          ),
        ));
  }
}