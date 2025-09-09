import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Settings List
            Expanded(
              child: ListView(
                children: [
                  _buildSettingItem(Icons.notifications_none, "Notification"),
                  _buildSettingItem(Icons.email_outlined, "Email Setting"),
                  _buildSettingItem(Icons.location_on_outlined, "Manage Addresses"),
                  _buildSettingItem(Icons.payment_outlined, "Manage Payment"),
                  _buildSettingItem(Icons.security_outlined, "Data Control"),
                ],
              ),
            ),

            const SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              child: const Text(
                "Log Out",
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildSettingItem(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black54),
          title: Text(title, style: const TextStyle(fontSize: 16)),
          onTap: () {},
        ),
        const Divider(height: 1),
      ],
    );
  }
}
