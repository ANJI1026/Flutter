import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'signup.dart';
import 'signin.dart';
import 'homepage.dart';
import 'forget.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({super.key});

  @override
  State<MyLogin> createState() => _MyLoginState();
}

class _MyLoginState extends State<MyLogin> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/loginn.jpeg'), fit: BoxFit.cover )),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Let's Get Started
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Let's Get",
                      style: TextStyle(
                        fontFamily: 'Italiana-Regular.ttf',
                        fontSize: 70,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                        height: 1.0,
                      ),
                      textHeightBehavior: TextHeightBehavior(
                        applyHeightToFirstAscent: false,
                        applyHeightToLastDescent: false,
                      ),
                    ),

                    Text(
                      "Started!",
                      style: TextStyle(
                        fontFamily: 'Italiana-Regular.ttf',
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE661FF), // magenta highlight
                        height: 1.0,
                      ),
                      textAlign: TextAlign.center,
                      textHeightBehavior: TextHeightBehavior(
                        applyHeightToFirstAscent: false,
                        applyHeightToLastDescent: false,
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 40,
                ),

                // SIGN IN Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Signin()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFAD00A4),
                    foregroundColor: Colors.white,
                    minimumSize: Size(160, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'SIGN IN',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // OR SIGN IN WITH
                const Text(
                  "OR SIGN IN WITH",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 10),

                // Icons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.email),
                      color: Color(0xFFD488FF),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.phone_android),
                      color: Color(0xFFD488FF),
                    ),
                  ],
                ),

                const Spacer(),

                // Sign Up Text
                Text.rich(
                  TextSpan(
                    text: "DON'T HAVE ACCOUNT? ",
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                    children: [
                      TextSpan(
                        text: "SIGN UP NOW",
                        style: TextStyle(
                          color: Color(0xFFE661FF),
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // 🧠 ACTION HERE (navigate or print)
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignUpScreen()),
                            );
                          },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
