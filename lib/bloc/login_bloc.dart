import 'package:bloc/bloc.dart';
import 'package:bloc_architecture/repository/auth/login_repository.dart';
import 'package:bloc_architecture/services/session/session_controller.dart';
import 'package:bloc_architecture/utils/enums.dart';
import 'package:equatable/equatable.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginStates> {
  LoginRepository loginRepository;
  LoginBloc({required this.loginRepository}) : super(LoginStates()) {
    on<ChangeEmail>(changeEmail);
    on<ChangePassword>(changePassword);
    on<LoginApi>(loginApi);
  }
 

  void changeEmail(ChangeEmail event, Emitter<LoginStates> emit) {
    print(event.email);
    emit(state.copyWith(email: event.email));
  }

  void changePassword(ChangePassword event, Emitter<LoginStates> emit) {
    emit(state.copyWith(password: event.password));
  }

  void loginApi(LoginApi event, Emitter<LoginStates> emit) async {
    Map<String, dynamic> data = {
      'email': state.email,
      'password': state.password,
    };
    emit(state.copyWith(status: PostApiStatus.loading));
    await loginRepository
        .loginApi(data)
        .then((response) async {
          if (response.error.isNotEmpty) {
            emit(
              state.copyWith(
                message: response.error,
                status: PostApiStatus.error,
              ),
            );
          } else {
            await SessionController().saveUserInPreference(response);
            await SessionController().getUserFromPreference();
            emit(
              state.copyWith(
                message: 'Login Successfully',
                status: PostApiStatus.success,
              ),
            );
          }
        })
        .onError((error, stackTrace) {
          emit(
            state.copyWith(
              message: error.toString(),
              status: PostApiStatus.error,
            ),
          );
        });
  }
}
