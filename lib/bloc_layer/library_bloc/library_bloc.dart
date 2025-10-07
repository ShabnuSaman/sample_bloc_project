import 'package:bloc/bloc.dart';
import 'package:sample_bloc_project/data_layer/service/library_service.dart';
import 'library_event.dart';
import 'library_state.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  LibraryService libraryService = LibraryService();
  LibraryBloc() : super(LibraryInitialState()) {

    on<FetchLibraryEvent>((event, emit) async {
      emit(LibraryInitialState());
      try {
        await libraryService.getLibraryDetails();
        if (libraryService.libraryDataList.isNotEmpty) {
          emit(LibrarySuccessState(libraryService.libraryDataList));
        } else {
          emit(LibraryErrorState(libraryService.responseModel.message!));
        }
      } catch (e) {
        emit(LibraryErrorState('Something went wrong: $e'));
      }
    });
  }
}
