import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel> getUser(int id);
}

@LazySingleton(as: UserRemoteDataSource)
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<UserModel> getUser(int id) async {
    final response = await dio.get(ApiEndpoints.getUser(id));
    if (response.statusCode == 200) {
      return UserModel.fromJson(response.data);
    } else {
      throw Exception();
    }
  }
}
