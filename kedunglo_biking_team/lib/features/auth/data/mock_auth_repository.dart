import 'dart:async';
import '../domain/auth_repository.dart';
import '../domain/user.dart';

class MockAuthRepository implements AuthRepository {
  User? _currentUser;

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    if (password.length < 4) {
      throw Exception('Password terlalu pendek');
    }

    _currentUser = User(
      id: 'user_1',
      name: 'Rider Kedunglo',
      email: email,
    );
    return _currentUser!;
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (password.length < 4) {
      throw Exception('Password terlalu pendek');
    }

    _currentUser = User(
      id: 'user_1',
      name: name,
      email: email,
    );
    return _currentUser!;
  }

  @override
  Future<User?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
  }
}
