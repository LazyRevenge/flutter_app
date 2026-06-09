import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DiseasesPlaceholderScreen extends StatelessWidget {
  const DiseasesPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Хронические заболевания'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/medcard'),
        ),
      ),
      body: const Center(
        child: Text('Хронические заболевания - в разработке'),
      ),
    );
  }
}
