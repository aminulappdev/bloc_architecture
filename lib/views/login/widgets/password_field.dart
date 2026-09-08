import 'package:bloc_architecture/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordTextField extends StatelessWidget {
  const PasswordTextField({super.key, required this.passwordFocus});

  final FocusNode passwordFocus;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginStates>(
      buildWhen: (previous, current) => previous.password != current.password,
      builder: (context, state) {
        return TextFormField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Enter Password',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter some text';
            }
            
            if (value.length < 6) {
              return 'Password length is less than 6';
            }
            return null;
          },
          obscureText: true,
          focusNode: passwordFocus,
          onChanged: (value) {
            context.read<LoginBloc>().add(ChangePassword(password: value));
          },
          onFieldSubmitted: (value) {},
        );
      },
    );
  }
}
