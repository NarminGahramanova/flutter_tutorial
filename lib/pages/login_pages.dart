import 'package:flutter/material.dart';
import 'package:mansur_ders/components/textform.dart' show Textform;
import 'package:mansur_ders/pages/registr_page.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RegExp emailValid = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.grey[800],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('asset/images/login.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                width: 320,
                height: 300,
                decoration: BoxDecoration(color: Colors.grey),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Textform(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter some email adress!";
                          } else if (!emailValid.hasMatch(value)) {
                            return "Please enter a valid email adress! ";
                          } else {
                            return null;
                          }
                        },
                        hintText: "Gmail",
                        obscureText: false,
                        prefixIcon: Icon(Icons.mail),
                        controller: emailController,
                      ),
                      Textform(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          } else if (emailValid.hasMatch(value)) {
                            return "Password must be at least 7 characters";
                          }
                        },
                        controller: passwordController,
                        hintText: "Password",
                        obscureText: true,
                        prefixIcon: Icon(Icons.lock),
                      ),
                      SizedBox(
                        width: 200,
                        height: 45,
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateColor.transparent,
                          ),
                          onPressed: () {
                            // if (emailController.text.isEmpty ||
                            //     passwordController.text.isEmpty) {
                            //   return;
                            // }

                            if (_formKey.currentState!.validate()) {
                              print('email: ${emailController.text}');
                              print('password: ${passwordController.text}');
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => HomePage(),
                                ),
                              );
                            }
                          },
                          child: Text('LOGIN'),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: SizedBox(
                          width: 200,
                          height: 45,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateColor.transparent,
                            ),
                            onPressed: () {
                              print('object');
                              Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) => RegistrPage()),);
                            },
                            child: Text('SIGN IN'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
