import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:raiseit/data/firebase/firebase_documents.dart';
import 'package:raiseit/domain/entities/app_user.dart';
import 'package:raiseit/domain/repositories/auth_repository.dart';

import '../firebase/firestore_fields.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  AuthRepositoryImpl(
    this._firebaseAuth,
    this._firestore,
    this._googleSignIn,
  );

  @override
  Future<AppUser> signInWithGoogle() async {
    try {

    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw Exception('Sign in cancelled by user');
    }

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);

    debugPrint("Google Sign-In successful1: ${userCredential}");
    final user = userCredential.user;
    if (user == null) {
      throw Exception('Firebase user is null');
    }

    final userRef =
        _firestore.collection(FirebaseDocuments.users).doc(user.uid);
    final snapshot = await userRef.get();

    final email = user.email ?? googleUser.email;
    final displayName = user.displayName ?? googleUser.displayName;
    final photoUrl = user.photoURL ?? googleUser.photoUrl;

    if (snapshot.exists) {
      await userRef.update({
        FirestoreFields.lastLoginAt: FieldValue.serverTimestamp(),
      });

      final data = snapshot.data() as Map<String, dynamic>;
      return AppUser(
        id: user.uid,
        email: data[FirestoreFields.email] as String? ?? email,
        displayName:
            data[FirestoreFields.displayName] as String? ?? displayName,
        photoUrl: data[FirestoreFields.photoUrl] as String? ?? photoUrl,
        isNew: false,
        mobileNumber: data[FirestoreFields.mobileNumber] as String? ?? "",
        mobileNumberVerified:
            data[FirestoreFields.mobileNumberVerified] as bool? ?? false,
      );
    } else {
      final newUserData = {
        FirestoreFields.email: email,
        FirestoreFields.displayName: displayName,
        FirestoreFields.photoUrl: photoUrl,
        FirestoreFields.createdAt: FieldValue.serverTimestamp(),
        FirestoreFields.lastLoginAt: FieldValue.serverTimestamp(),
        FirestoreFields.mobileNumberVerified: false,
        FirestoreFields.mobileNumber: "",
      };

      await userRef.set(newUserData);

      return AppUser(
        id: user.uid,
        email: email,
        displayName: displayName,
        photoUrl: photoUrl,
        isNew: true,
      );
    }
    } catch (e) {
      debugPrint("Error signing out of Google: $e");
      throw Exception('Failed to sign in with Google: $e');
    }
  }

  @override
  Future<void> startPhoneVerification({
    required String phoneNumber,
    required void Function(String verificationId, int? resendToken) onCodeSent,
    required void Function(FirebaseAuthException e) onVerificationFailed,
    required void Function(PhoneAuthCredential credential)
        onVerificationCompleted,
    required void Function(String verificationId) onCodeAutoRetrievalTimeout,
  }) async {
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: onVerificationCompleted,
      verificationFailed: onVerificationFailed,
      codeSent: onCodeSent,
      codeAutoRetrievalTimeout: onCodeAutoRetrievalTimeout,
    );
  }

  @override
  Future<void> verifySmsCodeAndLinkToCurrentUser({
    required String verificationId,
    required String smsCode,
  }) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No signed-in user to link phone credential.',
      );
    }

    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    // link phone to current (Google/Facebook) account, not separate account
    await user.linkWithCredential(credential);
  }

  @override
  Future<void> updateUserPhoneInFirestore({
    required String phoneNumber,
  }) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No signed-in user to update.',
      );
    }

    final userRef = _firestore.collection('users').doc(user.uid);

    await userRef.set(
      {
        'phoneNumber': phoneNumber,
        'phoneVerified': true,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  @override
  AppUser? getCurrentUser() {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;

    return AppUser(
      id: user.uid,
      email: user.email ?? "",
      displayName: user.displayName,
      photoUrl: user.photoURL,
      isNew: false,
    );
  }
}
