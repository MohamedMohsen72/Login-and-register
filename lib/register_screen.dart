import 'package:flutter/material.dart';
import 'package:login_app/login_screen.dart';
import 'package:login_app/widgets/Custom_Text_Field.dart';
import 'package:login_app/widgets/custom_continer.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController firstname=TextEditingController();
    TextEditingController lastname=TextEditingController();
    TextEditingController username=TextEditingController();
    TextEditingController email=TextEditingController();
    TextEditingController password=TextEditingController();
    TextEditingController confirmpassword=TextEditingController();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
                child: Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Text('Let’s Get Started!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            )),
            Text('Create an account on MNZL to get all features',
                style: TextStyle(fontWeight: FontWeight.w400),),
            CustomTextField(email: firstname, hintText: 'First Name', prefixIcon: Icon(Icons.person_3_outlined)),
            CustomTextField(email: lastname, hintText: 'Last Name', prefixIcon: Icon(Icons.person_3_outlined)),
            CustomTextField(email: username, hintText: 'User Name', prefixIcon: Icon(Icons.person_3_outlined)),
            CustomTextField(email: email, hintText: 'Email', prefixIcon: Icon(Icons.email_outlined)),
            CustomTextField(email: password, hintText: 'Password', prefixIcon: Icon(Icons.lock_outline)),
            CustomTextField(email: confirmpassword, hintText: 'Confirm Password', prefixIcon: Icon(Icons.lock_outline)),
            Padding(
              padding: const EdgeInsets.only(top: 20,bottom: 20),
              child: CustomContiner(text: 'CREATE'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? '),
                InkWell(
                  onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context) => LoginScreen(),)),
                  child: Text(
                    'Login here ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
        
          ],
        ),
      ),
    );
  }
}
