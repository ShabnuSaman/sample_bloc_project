import 'package:equatable/equatable.dart';
import '../../data_layer/model/library_model.dart';

abstract class LibraryState extends Equatable {
  const LibraryState();

  @override
  List<Object?> get props => [];
}

final class LibraryInitialState extends LibraryState {}

final class LibrarySuccessState extends LibraryState {
  final List<LibraryDTO> libraryData;

  const LibrarySuccessState(this.libraryData);

  @override
  List<Object> get props => [libraryData];
}

final class LibraryErrorState extends LibraryState {
  final String errorMessage;

  const LibraryErrorState(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
