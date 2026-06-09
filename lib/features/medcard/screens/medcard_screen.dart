import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/profile_switcher.dart';

class MedcardScreen extends StatelessWidget {
  const MedcardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Медкарта'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: ProfileSwitcher(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MedcardTile(
            title: 'Вакцинации',
            subtitle: 'Пройденные и предстоящие прививки',
            icon: Icons.vaccines_outlined,
            onTap: () => context.go('/medcard/vaccinations'),
          ),
          const SizedBox(height: 12),
          _MedcardTile(
            title: 'Хронические заболевания',
            subtitle: 'Диагнозы и плановые обследования',
            icon: Icons.monitor_heart_outlined,
            onTap: () => context.go('/medcard/diseases'),
          ),
          const SizedBox(height: 12),
          _MedcardTile(
            title: 'Медицинские записи',
            subtitle: 'История визитов к врачам',
            icon: Icons.medical_information_outlined,
            onTap: () => context.go('/medcard/records'),
          ),
        ],
      ),
    );
  }
}

class _MedcardTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _MedcardTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
