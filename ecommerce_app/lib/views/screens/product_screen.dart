import 'package:ecommerce_app/views/screens/home_screen/home_screen.dart';
import 'package:flutter/material.dart';


class UploadProductScreen extends StatelessWidget {
  const UploadProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          "Upload Product",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Name
            const Text("Product Name"),
            const SizedBox(height: 5),
            const TextField(
              decoration: InputDecoration(
                hintText: "Product Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Product Price
            const Text("Product Price"),
            const SizedBox(height: 5),
            const TextField(
              decoration: InputDecoration(
                hintText: "Product Price",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Category
            const Text("Category"),
            const SizedBox(height: 5),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                hintText: "Select Category",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "cat1", child: Text("Category 1")),
                DropdownMenuItem(value: "cat2", child: Text("Category 2")),
              ],
              onChanged: (value) {},
            ),
            const SizedBox(height: 15),

            // Condition
            const Text("Condition"),
            const SizedBox(height: 5),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                hintText: "Select Condition",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "new", child: Text("New")),
                DropdownMenuItem(value: "used", child: Text("Used")),
              ],
              onChanged: (value) {},
            ),
            const SizedBox(height: 15),

            // Contact
            const Text("Contact"),
            const SizedBox(height: 5),
            const TextField(
              decoration: InputDecoration(
                hintText: "Contact Number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Location
            const Text("Location"),
            const SizedBox(height: 5),
            const TextField(
              decoration: InputDecoration(
                hintText: "Select Location from Map",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Description
            const Text("Description"),
            const SizedBox(height: 5),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Describe your product in less than 15 lines...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Upload Pictures
            const Text("Upload Pictures"),
            const SizedBox(height: 5),
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(Icons.image, size: 40, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 15),

            // Terms and Conditions
            Row(
              children: [
                Checkbox(value: true, onChanged: (value) {}),
                const Text("I agree to the "),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "terms & conditions",
                    style: TextStyle(
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Submit Ad Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HomeScreen()),
                  );
                },
                child: const Text(
                  "Submit Ad",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
