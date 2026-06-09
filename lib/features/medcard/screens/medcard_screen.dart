import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../profile/models/user_model.dart';
import '../../profile/providers/profile_provider.dart';
import '../../../shared/theme/app_theme.dart';

class MedcardScreen extends ConsumerWidget {
  const MedcardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(activeProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              width: double.infinity,
              height: 64,
              color: const Color(0xFFE3E3E6),
            ),
            const SizedBox(height: 24),
            const Text(
              'Медкарта',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: profile.when(
                loading: () => const _ProfileCardPlaceholder(),
                error: (_, __) => const _ProfileCardPlaceholder(),
                data: (user) => _ProfileCard(user: user),
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _MedcardAction(
                    title: 'Вакцинации',
                    subtitle: 'Пройденные и предстоящие прививки',
                    icon: Icons.vaccines_outlined,
                    onTap: () => context.go('/medcard/vaccinations'),
                  ),
                  const SizedBox(height: 12),
                  _MedcardAction(
                    title: 'Хронические заболевания',
                    subtitle: 'Выберите диагнозы для подбора обследований',
                    icon: Icons.monitor_heart_outlined,
                    onTap: () => context.go('/medcard/diseases'),
                  ),
                  const SizedBox(height: 12),
                  _MedcardAction(
                    title: 'Обследования',
                    subtitle: 'Рекомендации по профилю и заболеваниям',
                    icon: Icons.fact_check_outlined,
                    onTap: () => context.go('/medcard/records'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final User? user;

  const _ProfileCard({required this.user});

  @override
  Widget build(BuildContext context) {
    final name = user?.fullName ?? 'Профиль';
    final birthDate = user == null ? null : _formatDate(user!.birthDate);
    final age = user == null ? null : _ageText(user!.birthDate);

    return Container(
      constraints: const BoxConstraints(minHeight: 92),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: const BoxDecoration(
              color: Color(0xFFFFD98D),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: Color(0xFFCB6C4A),
              size: 44,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '${age ?? '--'}  •  Женский',
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                ),
                const SizedBox(height: 7),
                Text(
                  'Дата рождения : ${birthDate ?? '--'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  String _ageText(DateTime birthDate) {
    final now = DateTime.now();
    var age = now.year - birthDate.year;
    final hadBirthday = now.month > birthDate.month ||
        (now.month == birthDate.month && now.day >= birthDate.day);
    if (!hadBirthday) age--;

    final mod10 = age % 10;
    final mod100 = age % 100;
    final word = mod10 == 1 && mod100 != 11
        ? 'год'
        : mod10 >= 2 && mod10 <= 4 && (mod100 < 10 || mod100 >= 20)
            ? 'года'
            : 'лет';
    return '$age $word';
  }
}

class _MedcardAction extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _MedcardAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        constraints: const BoxConstraints(minHeight: 76),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 7,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 34),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}

class _ProfileCardPlaceholder extends StatelessWidget {
  const _ProfileCardPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 92,
      child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}
