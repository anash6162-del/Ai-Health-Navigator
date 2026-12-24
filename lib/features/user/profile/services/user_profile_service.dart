
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create a profile for a newly registered user.
  Future<void> createUserProfile({
    required User user,
    required String fullName,
  }) async {
    await _firestore.collection('users').doc(user.uid).set({
      'userId': user.uid,
      'fullName': fullName.trim(),
      'email': user.email,
      'phoneNumber': user.phoneNumber,
      'dateOfBirth': null,
      'bloodGroup': null,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Retrieve the signed-in user's profile.
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserProfile(
      String userId,
      ) async {
    return await _firestore.collection('users').doc(userId).get();
  }

  // Update the signed-in user's profile.
  Future<void> updateUserProfile({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    await _firestore.collection('users').doc(userId).update({
      ...data,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
