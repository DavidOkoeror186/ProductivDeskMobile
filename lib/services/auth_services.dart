import 'package:firebase_auth/firebase_auth.dart';
import 'package:productiv_mobile/model/user.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  AuthUser? _userFromFirebaseUser(User? user) {
    return user != null ? AuthUser(uid: user.uid) : null;
  }
  //sign in anonymously

  Future<AuthUser?> signInAnon() async {
    try {
      UserCredential result = await _auth.signInAnonymously();
      User? user = result.user;
      return _userFromFirebaseUser(user);
    } catch (e) {
      return null;
    }
  }

  //signIn with email and password
  Future<AuthUser?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      User? user = result.user;
      print('sign in successful: ${user!.uid}');
      return _userFromFirebaseUser(user);
    } catch (e) {
      print('$e');
    }
    return null;
  }
// iign out

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      print("$e");
    }
  }

//register with email and password
  Future<AuthUser?> registerWithEmailAndPassword(
      String email, String password, String firstName) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      User? user = result.user;
      await user!.updateDisplayName(firstName);

      print('sign up successful : ${user.uid}');
      return _userFromFirebaseUser(user);
    } catch (e) {
      print('$e');
    }
    return null;
  }
}
