import 'package:flutter/material.dart';
import 'package:login_app/Appcolor.dart';


class CustomContiner extends StatelessWidget {
  const CustomContiner({
    super.key, required this.text,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 150,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Appcolor.primary, Colors.black38],
          begin: Alignment.topCenter,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadiusDirectional.all(
          Radius.circular(5),
        ),
      ),
      child:  Center(
        child: Text(
        text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
