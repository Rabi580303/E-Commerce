import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150'), // Profile image URL
            ),
            const SizedBox(height: 10),
            const Text(
              "Mansurul Hoque",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text(
              "mansurul9528@gmail.com",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Options List
            Expanded(
              child: ListView(
                children: [
                  _buildProfileItem(Icons.person_outline, "Profile"),
                  _buildProfileItem(Icons.payment_outlined, "Payment Methods"),
                  _buildProfileItem(Icons.history, "Order History"),
                  _buildProfileItem(Icons.location_on_outlined, "Delivery Address"),
                  _buildProfileItem(Icons.support_agent, "Support Center"),
                  _buildProfileItem(Icons.policy_outlined, "Legal Policy"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // New Edit Profile Button
            
             ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Edit Profile"),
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

  static Widget _buildProfileItem(IconData icon, String title) {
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





class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController =
        TextEditingController(text: "Mansurul Hoque");
    final TextEditingController userIdController =
        TextEditingController(text: "User12345");
    final TextEditingController emailController =
        TextEditingController(text: "mansurul9528@gmail.com");
    final TextEditingController aboutController =
        TextEditingController(text: "This is about me...");

    String selectedTheme = "Light";
    String selectedLanguage = "English";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Edit Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Edit Profile Picture
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage:
                        NetworkImage('https://via.placeholder.com/150'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: () {
                        // Pick image logic
                      },
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.teal,
                        child: Icon(Icons.edit, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 2. User Name and ID
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: userIdController,
              decoration: const InputDecoration(
                labelText: "User ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // 3. Email Address
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email Address",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // 4. About Me
            TextField(
              controller: aboutController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "About Me",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // 5. Location
            ListTile(
              leading: const Icon(Icons.location_on_outlined, color: Colors.black54),
              title: const Text("Location"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Location settings logic
              },
            ),
            const Divider(),

            // 6. Privacy Settings
            ListTile(
              leading: const Icon(Icons.lock_outline, color: Colors.black54),
              title: const Text("Privacy Settings"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Privacy settings logic
              },
            ),
            const Divider(),

            // 7. Theme
            ListTile(
              leading: const Icon(Icons.brightness_6_outlined, color: Colors.black54),
              title: const Text("Theme"),
              subtitle: Text(selectedTheme),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Theme change logic
              },
            ),
            const Divider(),

            // 8. Language Preferences
            ListTile(
              leading: const Icon(Icons.language_outlined, color: Colors.black54),
              title: const Text("Language Preferences"),
              subtitle: Text(selectedLanguage),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Language selection logic
              },
            ),
            const Divider(),

            const SizedBox(height: 25),

            // Save Changes Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Save profile logic
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
