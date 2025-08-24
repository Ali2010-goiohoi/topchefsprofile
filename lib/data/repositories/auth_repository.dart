import '../../core/api_client.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository(this.apiClient);

  Future<User> getUserDetails(int id) async {
    final response = await apiClient.get("/auth/details/$id");
    return User.fromJson(response.data);
  }

  Future<User> getMyProfile() async {
    final response = await apiClient.get("/auth/me");
    return User.fromJson(response.data);
  }
}
