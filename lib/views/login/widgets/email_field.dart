import 'package:bloc_architecture/bloc/login_bloc.dart';
import 'package:bloc_architecture/utils/validations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailTextField extends StatelessWidget {
  const EmailTextField({super.key, required this.emailFocus});

  final FocusNode emailFocus;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginStates>(
      buildWhen: (previous, current) => previous.email != current.email,
      builder: (context, state) {
        return TextFormField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Enter Email',
          ), 
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter some text';
            }

            if (!Validations.emailValidator(value)) {
              return 'Please enter valid email';
            }
            return null;
          },
          focusNode: emailFocus,
          onChanged: (value) {
            context.read<LoginBloc>().add(ChangeEmail(email: value));
          },
          onFieldSubmitted: (value) {},
        );
      },
    );
  }
}
