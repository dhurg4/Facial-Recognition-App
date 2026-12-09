import 'dart:typed_data';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AuthPeopleService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> uploadAndAuthorisePerson({
    required String name,
    required Uint8List videoBytes,
    Function(double progress)? onProgress,
    }) async {
      final User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User is not authenticated.');
      }

      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final String storagePath = 'auth_people_videos/${currentUser.uid}/$timestamp.mp4';

      // Upload video bytes to Firebase Storage
      final Reference storageRef = _storage.ref().child(storagePath);
      final UploadTask uploadTask = storageRef.putData(
        videoBytes,
        SettableMetadata(contentType: 'video/mp4'),
      );

      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        if (snapshot.totalBytes > 0 && onProgress != null) {
          onProgress(snapshot.bytesTransferred / snapshot.totalBytes);
        }
      });

      final TaskSnapshot completedSnapshot = await uploadTask;
      final String videoDownloadUrl = await completedSnapshot.ref.getDownloadURL();

      // Generate new document under 'auth_people'
      final DocumentReference docRef = _firestore.collection('auth_people').doc();

      // Save entry for Raspberry Pi to consume
      await docRef.set({
        'auth_id': docRef.id,
        'user_id': currentUser.uid,
        'name': name.trim(),
        'video': videoDownloadUrl,
        'created_at': FieldValue.serverTimestamp(),
      });
    }

  Future<void> deleteAuthorisedPerson({
    required String authId,
    required String storagePath,
    String? userId,
    }) async {
    // 1. Delete original video from Cloud Storage
    if (storagePath.isNotEmpty) {
      try {
        await _storage.ref().child(storagePath).delete();
      } catch (e) {
        // Continue even if file is missing in storage
        print("Warning: Could not delete video file: $e");
      }
    }

    // 2. Delete the primary auth_people document in Firestore
    await _firestore.collection('auth_people').doc(authId).delete();
  }
}