import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/app_theme.dart';

class DiseasesPlaceholderScreen extends StatefulWidget {
  const DiseasesPlaceholderScreen({super.key});

  @override
  State<DiseasesPlaceholderScreen> createState() =>
      _DiseasesPlaceholderScreenState();
}

class _DiseasesPlaceholderScreenState extends State<DiseasesPlaceholderScreen> {
  final Set<String> _selected = {
    'Артериальная гипертензия',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              title: 'Хронические заболевания',
              onBack: () => context.go('/medcard'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
                children: [
                  const _SearchField(),
                  const SizedBox(height: 14),
                  const _SectionTitle('Болезни сердца и сосудов'),
                  _DiseaseOption(
                    title: 'Артериальная гипертензия',
                    selected: _selected.contains('Артериальная гипертензия'),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Ишемическая болезнь сердца',
                    selected: _selected.contains('Ишемическая болезнь сердца'),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Цереброваскулярные болезни',
                    selected:
                        _selected.contains('Цереброваскулярные болезни'),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Сердечная недостаточность и нарушения ритма сердца',
                    selected: _selected.contains(
                      'Сердечная недостаточность и нарушения ритма сердца',
                    ),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Атеросклероз и поражения периферических артерий',
                    selected: _selected.contains(
                      'Атеросклероз и поражения периферических артерий',
                    ),
                    onChanged: _toggle,
                  ),
                  const SizedBox(height: 10),
                  const _SectionTitle('Болезни органов дыхания'),
                  _DiseaseOption(
                    title: 'Хроническая обструктивная болезнь легких',
                    selected: _selected.contains(
                      'Хроническая обструктивная болезнь легких',
                    ),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Бронхиальная астма',
                    selected: _selected.contains('Бронхиальная астма'),
                    onChanged: _toggle,
                  ),
                  _DiseaseOption(
                    title: 'Хронический бронхит и эмфизема легких',
                    selected: _selected.contains(
                      'Хронический бронхит и эмфизема легких',
                    ),
                    onChanged: _toggle,
                  ),
                  const SizedBox(height: 10),
                  const _SectionTitle('Эндокринные и метаболические нарушения'),
                  _DiseaseOption(
                    title: 'Сахарный диабет',
                    selected: _selected.contains('Сахарный диабет'),
                    onChanged: _toggle,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => context.go('/medcard/records'),
                    child: const Text('Сохранить'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggle(String title) {
    setState(() {
      if (_selected.contains(title)) {
        _selected.remove(title);
      } else {
        _selected.add(title);
      }
    });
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
                fontSize: 18,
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

class _DiseaseOption extends StatelessWidget {
  final String title;
  final bool selected;
  final ValueChanged<String> onChanged;

  const _DiseaseOption({
    required this.title,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(title),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.only(top: 2),
              color: selected ? const Color(0xFFB9D8F8) : const Color(0xFFCFCFCF),
              child: selected
                  ? const Icon(Icons.check, size: 10, color: AppColors.primary)
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
