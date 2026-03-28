import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:productiv_mobile/model/user.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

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
  Future<AuthUser?> registerWithEmailAndPassword(String email, String password,
      String firstName, String lastName, XFile? profileImage) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      User? user = result.user;
      // String? profileImageUrl;
      await user!.updateDisplayName('$firstName $lastName');
      // if (profileImage != null) {
      //   profileImageUrl =
      //       await uploadProfileImage(XFile(profileImage.path), user.uid);
      // }
      // if (profileImageUrl != null) {
      //   await user.updatePhotoURL(profileImageUrl);
     // }
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': email,
        'firstname': firstName,
        'lastName': lastName,
        'profileImageUrl': '',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      print('sign up successful : ${user.uid}');
      return _userFromFirebaseUser(user);
    } catch (e) {
      print('Error signing you up $e');
    }
    return null;
  }

  Future<String> uploadProfileImage(XFile imageFile, String userId) async {
    try {
      final file = File(imageFile.path);
      if (!await file.exists()) {
        print('error, File does not exist!');
        return '';
      }
      final storageRef =
          _storage.ref().child('profile_image/$userId/jpg');

      final UploadTask uploadtask = storageRef.putFile(File(imageFile.path),
          SettableMetadata(customMetadata: {'uploadedBy': userId}));

      final TaskSnapshot snapshot = await uploadtask;
      final downloadURL = await snapshot.ref.getDownloadURL();
      print('profile image uploaded: $downloadURL');

      return downloadURL;
    } catch (e) {
      print('error uploading picture : $e');
      rethrow;
    }
  }
}
