import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import '../../data_layer/model/library_model.dart';

@immutable
sealed class LibrayState extends Equatable {}

final class LibrayInitial extends LibrayState {
  @override
  List<Object?> get props => [];
}

final class LibraySuccessState extends LibrayState {
  final List<LibraryDTO> libraryData;
  LibraySuccessState(this.libraryData);

  @override
  List<Object?> get props => [libraryData];
}

final class LibrayErrorState extends LibrayState {
  final String errorMessage;
  LibrayErrorState(this.errorMessage);
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}
