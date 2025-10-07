import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sample_bloc_project/data_layer/model/library_model.dart';
import 'package:sample_bloc_project/data_layer/service/library_service.dart';

import 'libray_state.dart';

class LibrayCubit extends Cubit<LibrayState> {
  LibraryService libraryService = LibraryService();

  LibrayCubit() : super(LibrayInitial(

  ));

  Future<void> getLibraryDetails() async {
    try {
      await libraryService.getLibraryDetails();

      if (libraryService.libraryDataList.isNotEmpty) {
        emit(LibraySuccessState(libraryService.libraryDataList));
      } else {
        emit(LibrayErrorState(
            libraryService.responseModel.message ?? 'No data found'));
      }
    } catch (e) {
      emit(LibrayErrorState('Something went wrong: $e'));
    }
  }
}
