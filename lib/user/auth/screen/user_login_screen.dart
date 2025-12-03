import "package:flutter/material.dart";
import "package:flutter_application_1/core/common/widget/my_button.dart";
import "package:flutter_application_1/user/auth/screen/signup_screen.dart";

class UserLoginScreen extends StatelessWidget {
  const UserLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // 🔹 TOP IMAGE (takes 2 parts of the screen)
            Expanded(
              flex: 2,
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  "assets/login.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 🔹 FORM (takes remaining space)
            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    TextField(
                      autocorrect: false,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                        labelText: 'Enter your email',
                        hintText: 'Enter email',
                      ),
                    ),
                    SizedBox(height: 15),

                    TextField(
                      autocorrect: false,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(),
                        labelText: 'Enter your password',
                        hintText: 'Enter password',
                      ),
                    ),

                    SizedBox(height: 20),

                    MyButtons(
                      onTap: () {},
                      text: "Login",
                    ),

                    Spacer(),   // 🔹 pushes "Sign Up" row to bottom

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account?"),
                        SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
