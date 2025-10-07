import '../../utils/app_urls.dart';
import '../api/api_client.dart';

class AuthRepo {
  ApiClient apiClient = ApiClient();

  Future<Response> login(Map<String, dynamic> authPayload) async {
    return await apiClient.postData(
        AppUrls.signIn,authPayload
    );
  }
}