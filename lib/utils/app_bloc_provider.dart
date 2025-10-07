import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample_bloc_project/bloc_layer/auth_bloc/auth_bloc.dart';
import 'package:sample_bloc_project/bloc_layer/library_bloc/library_bloc.dart';
import 'package:sample_bloc_project/bloc_layer/library_cubit/libray_cubit.dart';
import 'package:sample_bloc_project/bloc_layer/library_bloc/library_event.dart';

class AppBlocProvider {
  static final libraryBloc = LibraryBloc()..add(FetchLibraryEvent());
  static final authBloc = AuthBloc();
  static final libraryCubit = LibrayCubit()..getLibraryDetails();

  static List<BlocProvider> get allBlocProviders {
    return [
      BlocProvider<LibraryBloc>.value(value: libraryBloc),
      BlocProvider<AuthBloc>.value(value: authBloc),
      BlocProvider<LibrayCubit>.value(value: libraryCubit),
    ];
  }

  static void dispose() {
    libraryBloc.close();
    authBloc.close();
    libraryCubit.close();
  }
}
