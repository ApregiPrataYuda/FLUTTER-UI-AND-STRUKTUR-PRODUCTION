import 'package:flutter/material.dart';
import '../pages/home/home_page.dart';
import '../pages/booking/booking_page.dart';
import '../pages/profile/profile_page.dart';



class AppRoutes {
  static const home = '/';
  static const booking = '/booking';
  static const profile = '/profile';

  static final routes = {
    home: (context) => const HomePage(),
    booking: (context) => const BookingPage(),
    profile: (context) => const ProfilePage(),
  };
}