import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthProvider extends StateNotifier<User?> {
  AuthProvider() : super(FirebaseAuth.instance.currentUser) {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      state = user;
    });
  }

  User? get user => state;

  String? get uid {
    final user = state;
    if (user == null) {
      throw Exception('No authenticated user found.');
    }
    return user.uid;
  }
}

final authProvider = StateNotifierProvider<AuthProvider, User?>((ref) {
  return AuthProvider();
}); 
