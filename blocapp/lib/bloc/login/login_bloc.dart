import 'package:blocapp/bloc/login/login_event.dart';
import 'package:blocapp/bloc/login/login_state.dart';
import 'package:blocapp/data/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());
      await Future.delayed(const Duration(seconds: 1));
      if (mockUsers[event.email] == event.password) {
        emit(LoginSuccess(event.email));
      } else {
        emit(LoginFailure("Sign in failed"));
      }
    });

    on<LogoutRequested>((event, emit) {
      emit(LoginInitial());
    });
  }
}
