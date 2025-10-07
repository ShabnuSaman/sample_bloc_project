import 'package:sample_bloc_project/data_layer/api/api_client.dart';
import 'package:sample_bloc_project/data_layer/model/library_model.dart';
import 'package:sample_bloc_project/data_layer/repository/library_repo.dart';
import '../model/response/response_model.dart';

class LibraryService implements LibraryRepo {
  LibraryRepo libraryRepo = LibraryRepo();
  @override
  ApiClient apiClient = ApiClient();
  List<LibraryDTO> libraryDataList = [];
  ResponseModel responseModel = ResponseModel(false, 'Unable to fetch details');
  @override

  ///get
  Future<Response> getLibraryDetails() async {
    Response response = await libraryRepo.getLibraryDetails();
    try {
      if (response.statusCode == 200) {
        if (response.body != null && response.body!.isNotEmpty) {
          libraryDataList = (response.body as List)
              .map((e) => LibraryDTO.fromJson(e))
              .toList();
          responseModel = ResponseModel(true, 'Fetched  successfully');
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


