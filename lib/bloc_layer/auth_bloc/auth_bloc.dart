import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sample_bloc_project/data_layer/service/auth_service.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  AuthService authService = AuthService();

  AuthBloc() : super(AuthInitial()) {
    on<AuthRequest>((event, emit) async {

      final payload = {
        "userName": event.username,
        "password": event.password,
      };

      try {
        await authService.login(payload);

        if (authService.responseModel.isSuccess==true) {
          emit(AuthSuccess(authService.responseModel.message.toString()));
        } else {
          emit(AuthError(authService.responseModel.message.toString()));
        }
      } catch (e) {
        emit(AuthError("Login failed: ${e.toString()}"));
      }
    });
  }
}
