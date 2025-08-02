import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:login_app/Appcolor.dart';
import 'package:login_app/login_screen.dart';
import 'package:login_app/widgets/logo_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
      () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginScreen(),
          )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 115),
                  LogoText(),
                  SizedBox(height: 120),
                  Center(
                      child: Image(
                    image: AssetImage('Image/authent.png'),
                    filterQuality: FilterQuality.high,
                  )),
                  SizedBox(height: 50),
                  Text(
                    'LOREM IPSUM ',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Lorem Ipsum is a dummy text \n used as placeholder',
                    style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 22,
                        color: Appcolor.text),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            )),
        Positioned(
          child: SvgPicture.asset('Image/Vector.svg'),
          top: 0,
          left: 75,
        ),
        Positioned(
          child: SvgPicture.asset('Image/Group.svg'),
          top: 320,
          left: 50,
        ),
        Positioned(
          child: SvgPicture.asset('Image/Vector.svg'),
          top: 0,
          left: 125,
          bottom: 530,
        ),
        Positioned(
          child: SvgPicture.asset('Image/Group.svg'),
          top: 270,
          left: 97,
        ),
      ],
    );
  }
}
