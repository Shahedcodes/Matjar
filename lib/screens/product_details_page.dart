import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  final String id;
  final String name;
  final String imageUrl;

  const ProductDetailsPage({
    super.key,
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          name,
          style: const TextStyle(
              color: Colors.black), // Optional: Adjust text color
        ),
        iconTheme: const IconThemeData(
            color: Colors.black), // Optional: Adjust icon color
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Center(
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
              ),
              const SizedBox(height: 20),
              // Add more widgets as needed
            ],
          ),
        ),
      ),
    );
  }
}
