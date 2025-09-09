import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text('Notifications', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Clear All', style: TextStyle(color: Colors.grey)),
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          notificationTile('assets/images/noti_sc_pic_1.png',
              'Your Order Will Be Ship. Once We Get Confril Address', '16 minute ago'),

          notificationTile('assets/images/noti_sc_pic_2.png',
              'Special Offer On Bean Upto 46% Off All The Products', '26 minute ago'),

          notificationTile('assets/images/not_sc_pic_3.png',
              'New Products You May Like Are Available Go And Show Now.', '49 minute ago'),

          notificationTile('assets/images/not_sc_pic_4.png',
              'Your Order 3 Summery Green Chiar Has Been Shipped!', '16 days ago'),
        ],
      ),
    );
  }

  Widget notificationTile(String img, String title, String time) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(img, height: 48, width: 48, fit: BoxFit.cover),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
                SizedBox(height: 4),
                Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
