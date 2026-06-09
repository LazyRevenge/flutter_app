import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_model.dart';
import '../repositories/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

final usersProvider = AsyncNotifierProvider<UsersNotifier, List<User>>(
  UsersNotifier.new,
);

class UsersNotifier extends AsyncNotifier<List<User>> {
  @override
  Future<List<User>> build() async {
    final repository = ref.read(profileRepositoryProvider);
    return repository.getAll();
  }

  Future<void> reload() async {
    final repository = ref.read(profileRepositoryProvider);
    state = const AsyncLoading();
    state = await AsyncValue.guard(repository.getAll);
  }

  Future<void> add(User user) async {
    final repository = ref.read(profileRepositoryProvider);
    await repository.insert(user);
    state = await AsyncValue.guard(repository.getAll);
  }
}

/// Stores the active profile id. On first build it selects the first user in DB.
final activeUserProvider =
    AsyncNotifierProvider<ActiveUserNotifier, int?>(ActiveUserNotifier.new);

class ActiveUserNotifier extends AsyncNotifier<int?> {
  @override
  Future<int?> build() async {
    final repository = ref.read(profileRepositoryProvider);
    final users = await repository.getAll();
    return users.isEmpty ? null : users.first.id;
  }

  void select(int userId) {
    state = AsyncData(userId);
  }
}

final activeProfileProvider =
    AsyncNotifierProvider<ActiveProfileNotifier, User?>(
  ActiveProfileNotifier.new,
);

class ActiveProfileNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    final userId = ref.watch(activeUserProvider).valueOrNull;
    if (userId == null) return null;

    final repository = ref.read(profileRepositoryProvider);
    return repository.getById(userId);
  }
}

final currentUserIdProvider = Provider<int>((ref) {
  final userId = ref.watch(activeUserProvider).valueOrNull;
  if (userId == null) {
    throw StateError('Активный профиль не выбран');
  }
  return userId;
});
