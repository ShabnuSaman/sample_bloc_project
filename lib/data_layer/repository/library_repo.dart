import '../../utils/app_urls.dart';
import '../api/api_client.dart';

class LibraryRepo {
  ApiClient apiClient = ApiClient();

  Future<Response> getLibraryDetails() async {
    return await apiClient.getData(
      AppUrls.getAllBookDetailsWithoutPagination,
    );
  }
}
