import '../datasources/remote/user_remote_datasource.dart';
import '../models/user/user_model.dart';

class UserRepository {
  final UserRemoteDataSource _remoteDataSource;

  UserRepository(this._remoteDataSource);

  Stream<UserModel?> watchUser(String userId) {
    return _remoteDataSource.watchUser(userId);
  }

  Future<UserModel?> getUser(String userId) {
    return _remoteDataSource.getUser(userId);
  }

  Future<void> saveUser(UserModel user) {
    return _remoteDataSource.saveUser(user);
  }
}
