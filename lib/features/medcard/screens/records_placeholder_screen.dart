import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RecordsPlaceholderScreen extends StatelessWidget {
  const RecordsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Медицинские записи'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/medcard'),
        ),
      ),
      body: const Center(child: Text('Медицинские записи - в разработке')),
    );
  }
}
