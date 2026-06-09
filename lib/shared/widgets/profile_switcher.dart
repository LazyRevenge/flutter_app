import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/profile/models/user_model.dart';
import '../../features/profile/providers/profile_provider.dart';
import '../theme/app_theme.dart';

class ProfileSwitcher extends ConsumerStatefulWidget {
  const ProfileSwitcher({super.key});

  @override
  ConsumerState<ProfileSwitcher> createState() => _ProfileSwitcherState();
}

class _ProfileSwitcherState extends ConsumerState<ProfileSwitcher> {
  final LayerLink _link = LayerLink();
  OverlayEntry? _overlay;

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _removeOverlay() {
    _overlay?.remove();
    _overlay = null;
  }

  void _toggleOverlay(List<User> users, int? activeUserId) {
    if (_overlay != null) {
      _removeOverlay();
      return;
    }

    _overlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: _removeOverlay,
              behavior: HitTestBehavior.opaque,
              child: const ColoredBox(color: Colors.transparent),
            ),
          ),
          CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: const Offset(0, 46),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
              color: const Color(0xFF5B5B5B),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 164),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: users
                      .map(
                        (user) => _ProfileMenuItem(
                          user: user,
                          selected: user.id == activeUserId,
                          onTap: () {
                            final id = user.id;
                            if (id != null) {
                              ref.read(activeUserProvider.notifier).select(id);
                            }
                            _removeOverlay();
                          },
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlay!);
  }

  @override
  Widget build(BuildContext context) {
    final usersAsync = ref.watch(usersProvider);
    final activeUserId = ref.watch(activeUserProvider).valueOrNull;
    final activeProfile = ref.watch(activeProfileProvider);

    return usersAsync.when(
      loading: () => const SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      error: (_, __) => const Icon(Icons.error_outline),
      data: (users) {
        return CompositedTransformTarget(
          link: _link,
          child: InkWell(
            onTap: users.isEmpty
                ? null
                : () => _toggleOverlay(users, activeUserId),
            borderRadius: BorderRadius.circular(24),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: const Icon(
                    Icons.person_outline,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 8),
                activeProfile.when(
                  loading: () => const Text(
                    'Профиль',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  error: (_, __) => const Text(
                    'Профиль',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  data: (user) => Text(
                    user?.fullName ?? 'Профиль',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final User user;
  final bool selected;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.user,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        child: Row(
          children: [
            Icon(
              selected ? Icons.account_circle : Icons.account_circle_outlined,
              size: 18,
              color: selected ? Colors.white : const Color(0xFFB9C7FF),
            ),
            const SizedBox(width: 8),
            Text(
              user.fullName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
