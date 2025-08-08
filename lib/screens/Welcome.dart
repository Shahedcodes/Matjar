// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'product_listing_page.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => ProductListingPage()),
          );
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image:
                  AssetImage('assets/images/splash.png'), // Your splash image
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );
  }
}
