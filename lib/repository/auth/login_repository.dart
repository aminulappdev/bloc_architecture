import 'package:bloc_architecture/config/app_urls.dart';
import 'package:bloc_architecture/data/network/network_api_services.dart';
import 'package:bloc_architecture/model/user/user_model.dart';

class LoginRepository {
  final _api = NetworkApiServices();

  Future<UserModel> loginApi(dynamic data) async {
    final response = await _api.postApi(AppUrls.loginUrl, data);
    return UserModel.fromJson(response);
  }
}
