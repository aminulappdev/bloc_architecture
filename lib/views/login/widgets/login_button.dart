import 'package:bloc_architecture/bloc/login_bloc.dart';
import 'package:bloc_architecture/config/components/colors_plate.dart';
import 'package:bloc_architecture/config/routes/routes_name.dart';
import 'package:bloc_architecture/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomLoginButton extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final GlobalKey<FormState>? formkey;
  const CustomLoginButton({
    super.key,
    this.height = 45, 
    this.width = 200,
    required this.text,
    this.formkey,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginStates>(
      listenWhen: (previous, current) =>
          previous.postApiStatus != current.postApiStatus,
      listener: (context, state) {
        if (state.postApiStatus == PostApiStatus.error) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state.postApiStatus == PostApiStatus.success) {
          Navigator.pushNamed(context, RoutesName.homeScreen);
        }
        if (state.postApiStatus == PostApiStatus.loading) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Loading...')));
        }
      },
      child: BlocBuilder<LoginBloc, LoginStates>(
        buildWhen: (previous, current) =>
            previous.postApiStatus != current.postApiStatus,
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              if (formkey!.currentState!.validate()) {
                context.read<LoginBloc>().add(LoginApi());
              }
            },
            child: Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: ColorsPlate.blueColor,
              ),
              child: state.postApiStatus == PostApiStatus.loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Center(child: Text(text)),
            ),
          );
        },
      ),
    );
  }
}
