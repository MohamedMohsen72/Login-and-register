import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:login_app/Appcolor.dart';
import 'package:login_app/register_screen.dart';
import 'package:login_app/widgets/Custom_Text_Field.dart';
import 'package:login_app/widgets/custom_continer.dart';
import 'package:login_app/widgets/logo_text.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController username = TextEditingController();

    return Scaffold(
      body: Stack(
        children: [
          // Positioned decorationsعغ
          Positioned(
            left: 50,
            top: 0,
            child: SvgPicture.asset('Image/Rectangle 12.svg'),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: SvgPicture.asset('Image/Rectangle 11.svg'),
          ),

          // Scrollable content
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 150),
                  const LogoText(),
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome back!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Log in to existing LOGO account',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                  ),

                  CustomTextField(
                    email: username,
                    hintText: 'username',
                    prefixIcon: const Icon(Icons.person_3_outlined),
                  ),

                  CustomTextField(
                    email: username,
                    hintText: 'Password',
                    prefixIcon: const Icon(Icons.lock_open_outlined),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  CustomContiner(text: 'LOG IN',),
                  const SizedBox(height: 30),
                  Image.asset('Image/Group 266.png'),
                  const SizedBox(height: 30),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don’t have an account? '),
                      InkWell(
                        onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context) => RegisterScreen(),)),
                        child: Text(
                          'Sign Up ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

