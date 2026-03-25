import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/features/auth/data/auth_repository.dart';

final authRepositoryProvider = Provider((ref) => AuthRepository());

final authStateProvider = StreamProvider((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

final loginProvider = Provider((ref) {
  return ref.read(authRepositoryProvider).login;
});
