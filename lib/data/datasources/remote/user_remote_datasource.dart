import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../config/constants/app_constants.dart';
import '../../models/user/user_model.dart';

class UserRemoteDataSource {
  final FirebaseFirestore _firestore;

  UserRemoteDataSource(this._firestore);

  Stream<UserModel?> watchUser(String userId) {
    return _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .snapshots()
        .map((snapshot) {
          if (!snapshot.exists || snapshot.data() == null) {
            return null;
          }

          return UserModel.fromJson({
            ...snapshot.data()!,
            'id': snapshot.id,
          });
        });
  }

  Future<UserModel?> getUser(String userId) async {
    final snapshot = await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .get();

    if (!snapshot.exists || snapshot.data() == null) {
      return null;
    }

    return UserModel.fromJson({
      ...snapshot.data()!,
      'id': snapshot.id,
    });
  }

  Future<void> saveUser(UserModel user) async {
    await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(user.id)
        .set(user.toJson(), SetOptions(merge: true));
  }
}
