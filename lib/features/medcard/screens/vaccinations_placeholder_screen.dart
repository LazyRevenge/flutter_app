import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class VaccinationsPlaceholderScreen extends StatelessWidget {
  const VaccinationsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вакцинации'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/medcard'),
        ),
      ),
      body: const Center(child: Text('Список вакцинаций - в разработке')),
    );
  }
}
