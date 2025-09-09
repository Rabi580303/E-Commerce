
import 'package:ecommerce_app/views/screens/favourite_screen.dart';
import 'package:ecommerce_app/views/screens/home_screen/home_screen.dart';
import 'package:ecommerce_app/views/screens/product_screen.dart';
import 'package:ecommerce_app/views/screens/profile_screen.dart';
import 'package:ecommerce_app/views/screens/shopping_screen.dart';
import 'package:flutter/material.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FavouriteScreen(),
    ShoppingScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
@override
  Widget build(BuildContext context) {
    return Scaffold(

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,



        floatingActionButton: FloatingActionButton(onPressed: (){


           Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UploadProductScreen()),
                );


        },
    backgroundColor: Colors.teal,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
    child: Icon(Icons.add,color:Colors.white),

    ),
      

      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF2A5298),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
             icon: Image.asset(
              "assets/images/nav_bar_pic_1.png",
              height: 24,
              color: Colors.grey,
            ),
            activeIcon: Image.asset(
              "assets/images/nav_bar_pic_1.png",
              height: 24,
              color: const Color(0xFF00897B),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
             icon: Image.asset(
              "assets/images/nav_bar_pic_2.png",
              height: 24,
              color: Colors.grey,
            ),
            activeIcon: Image.asset(
              "assets/images/nav_bar_pic_2.png",
              height: 24,
              color: const Color(0xFF00897B),
            ),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
             icon: Image.asset(
              "assets/images/nav_bar-pic_3.png",
              height: 24,
              color: Colors.grey,
            ),
            activeIcon: Image.asset(
              "assets/images/nav_bar-pic_3.png",
              height: 24,
              color: const Color(0xFF00897B),
            ),
            label: "Shopping",
          ),
          BottomNavigationBarItem(
              icon: Image.asset(
              "assets/images/nav_bar-pic_4.png",
              height: 24,
              color: Colors.grey,
            ),
            activeIcon: Image.asset(
            "assets/images/nav_bar-pic_4.png",
              height: 24,
              color: const Color(0xFF00897B),
            ),
            label: "Profile",
         ),
        ],
    ),
  
    

        

    );
  }
}  