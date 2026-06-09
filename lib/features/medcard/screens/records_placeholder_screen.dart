import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/app_theme.dart';

class RecordsPlaceholderScreen extends StatelessWidget {
  const RecordsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              title: 'Обследования',
              onBack: () => context.go('/medcard'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: const [
                  _SearchField(),
                  SizedBox(height: 14),
                  _SectionTitle('Визит к терапевту'),
                  _ExamCard(
                    title: 'Профилактический осмотр',
                    subtitle: 'Оценка общего состояния',
                    status: _ExamStatus.done,
                  ),
                  SizedBox(height: 12),
                  _SectionTitle('Лабораторные анализы'),
                  _ExamCard(
                    title: 'Общий анализ крови',
                    subtitle: 'Выявление анемии, воспалительных процессов',
                  ),
                  SizedBox(height: 10),
                  _ExamCard(
                    title: 'Анализ крови на глюкозу',
                    subtitle: 'Скрининг на сахарный диабет',
                    status: _ExamStatus.done,
                  ),
                  SizedBox(height: 12),
                  _SectionTitle('Другие специалисты'),
                  _ExamCard(
                    title: 'Флюорография',
                    subtitle: 'Скрининг на туберкулез и заболевания легких',
                  ),
                  SizedBox(height: 10),
                  _ExamCard(
                    title: 'Осмотр стоматолога',
                    subtitle: 'Профилактика и санация полости рта',
                    status: _ExamStatus.missed,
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

class _Header extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const _Header({required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      color: const Color(0xFFE3E3E6),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.primary,
              size: 34,
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFDADADA),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerLeft,
      child: const Text(
        'Поиск',
        style: TextStyle(color: Colors.black54, fontSize: 14),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: Colors.black,
        ),
      ),
    );
  }
}

enum _ExamStatus { done, missed }

class _ExamCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final _ExamStatus? status;

  const _ExamCard({
    required this.title,
    required this.subtitle,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final icon = switch (status) {
      _ExamStatus.done => Icons.check_circle,
      _ExamStatus.missed => Icons.warning,
      null => null,
    };
    final color = switch (status) {
      _ExamStatus.done => const Color(0xFF129B2F),
      _ExamStatus.missed => Colors.red,
      null => Colors.transparent,
    };

    return Container(
      constraints: const BoxConstraints(minHeight: 58),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.black),
                ),
              ],
            ),
          ),
          if (icon != null) Icon(icon, color: color, size: 16),
        ],
      ),
    );
  }
}
