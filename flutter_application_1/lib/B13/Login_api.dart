import 'package:dio/dio.dart';

class LoginApi {
  Dio dio = Dio();

  Future<int?> login(String username, String password) async {
    String url = "https://dummyjson.com/auth/login";

    try {
      var response = await dio.post(
        url,
        data: {"username": username, "password": password},
      );

      if (response.statusCode == 200) {
        return response.data["id"]; 
      }
    } catch (e) {
      print("Lỗi login: $e");
    }

    return null; 
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    String url = "https://dummyjson.com/users/$id";

    try {
      var res = await dio.get(url);
      if (res.statusCode == 200) return res.data;
    } catch (e) {
      print("Lỗi get user: $e");
    }
    return null;
  }
}

var loginApi = LoginApi();
