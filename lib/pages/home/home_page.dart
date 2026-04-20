import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../pages/booking/booking_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  final pages = [
    const Center(child: Text("Home")),
    const Center(child: Text("Booking")),
    const Center(child: Text("Notif")),
    const Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Booking App"),
      body: pages[index],
      bottomNavigationBar: CustomBottomBar(
        onTap: (i) => setState(() => index = i),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const BookingFormPage(),
    ),
  );
},
        child: const Icon(Icons.article, color: Colors.white,),
        backgroundColor: Colors.teal,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}