import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import 'detail_page.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  final List<String> bookings = const [
    "Booking Hotel",
    "Booking Tiket",
    "Booking Salon",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Booking"),
      body: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(bookings[index]),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    title: bookings[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}