import 'package:sample_bloc_project/data_layer/repository/auth_repo.dart';

import '../../utils/app_urls.dart';
import '../api/api_client.dart';
import '../model/response/response_model.dart';

class AuthService implements AuthRepo {
  @override
  ApiClient apiClient = ApiClient();
  AuthRepo authRepo = AuthRepo();
  ResponseModel responseModel = ResponseModel(false, 'Unable to fetch details');

  @override
  Future<Response> login(Map<String, dynamic> authPayload) async {
    Response response = await authRepo.login(authPayload);
    try {
      if (response.statusCode == 200) {
        if (response.body != null && response.body!.isNotEmpty) {
          responseModel = ResponseModel(true, 'Login successfully Completed');
        } else {
          responseModel = ResponseModel(false, 'Response body is empty');
        }
      } else {
        responseModel = ResponseModel(
            false, response.statusText ?? 'Unknown error occurred');
      }
      return response;
    } catch (e) {
      responseModel = ResponseModel(false, e.toString());
      rethrow;
    }
  }
}
