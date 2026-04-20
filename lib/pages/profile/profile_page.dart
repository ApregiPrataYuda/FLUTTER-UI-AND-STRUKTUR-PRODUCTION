import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Profile"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
            SizedBox(height: 10),
            Text(
              "Nama User",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("user@email.com"),
          ],
        ),
      ),
    );
  }
}