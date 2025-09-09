import 'package:ecommerce_app/views/screens/home_screen/home_screen.dart';
import 'package:ecommerce_app/views/widgets/nav_bar.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create Account",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text(
              "Let's Create Account Togther",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Full Name Field
            const TextField(
              decoration: InputDecoration(
                labelText: "Full Name",
                hintText: "Enter Your Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Email Field
            const TextField(
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Enter Your Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Password Field
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Main Sign Up Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {


                   Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BottomNavbar()),
                );
              },
              child: const Center(
                child: Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 15,),

            // Google Sign Up Button
            

            SizedBox(width: double.infinity,
               child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Image.network(
                    'https://img.icons8.com/color/48/google-logo.png',
                    height: 20,
                  ),
                  label:  Text("Sign Up With Google",
                  
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
             ),
            
            const SizedBox(height: 15),

            // Already Have Account
            Center(
              child: GestureDetector(
                onTap: () {},
                child: const Text.rich(
                  TextSpan(
                    text: "Already Have An Account? ",
                    style: TextStyle(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Sign In",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const Spacer(),

            // // Bottom Navigation Button to Home
            // ElevatedButton(
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.teal ,
            //     padding: const EdgeInsets.symmetric(vertical: 15),
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(8),
            //     ),
            //   ),
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const BottomNavbar()),
            //     );
            //   },
            //   child: const Center(
            //     child: Text(
            //       "Go to Home",
            //       style: TextStyle(color: Colors.white, fontSize: 16),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
