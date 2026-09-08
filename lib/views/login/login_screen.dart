import 'package:bloc_architecture/bloc/login_bloc.dart';
import 'package:bloc_architecture/main.dart';
import 'package:bloc_architecture/views/login/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late LoginBloc _loginBloc;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  FocusNode emailFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();

  @override
  void initState() {
    _loginBloc = LoginBloc(loginRepository: getIt());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => _loginBloc,
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  EmailTextField(emailFocus: emailFocus),
                  SizedBox(height: 20),
                  PasswordTextField(passwordFocus: passwordFocus),
                  SizedBox(height: 20),
                  CustomLoginButton(
                    formkey: formKey,
                    text: 'Login',
                    height: 50,
                    width: 200,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
