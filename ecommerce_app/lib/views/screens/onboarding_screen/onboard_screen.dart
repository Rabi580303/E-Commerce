import 'package:ecommerce_app/views/screens/auth_screens/signup_screen/sign_in_screen/sign_up.dart';
import 'package:ecommerce_app/views/screens/auth_screens/signup_screen/sign_in_screen/signin.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _controller = PageController();
  int currentIndex = 0;

  List<Map<String, String>> onboardingData = [
    {
      "image": "assets/images/chair 1.png",
      "title": "View And Experience Furniture With The Help Of Augmented Reality,",
    },
    {
      "image":"assets/images/on_board 2.png",
      "title": "Design Your Space With Augmented Reality By Creating Room",
    },
    {
      "image": "assets/images/chair 3.png",
      "title": "Explore World Class Top Furniture As Per Your Requirements & Choice",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        onPageChanged: (index) {
          setState(() => currentIndex = index);
        },
        itemCount: onboardingData.length,
        itemBuilder: (_, i) {
          return Padding(padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  child: Image.asset(
                    onboardingData[i]["image"]!,
                    height: 300,
                    width: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 40),
                Text(
                  onboardingData[i]["title"]!,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => _controller.jumpToPage(2),
                      child: Text("Skip"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (i == onboardingData.length - 1) {
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>SignInScreen()));

                        } else {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        }
                      },
                      child: Text(i == onboardingData.length - 1 ? "Get Started" : ">"),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

