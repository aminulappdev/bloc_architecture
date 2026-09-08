import 'package:bloc_architecture/config/components/custom_button.dart';
import 'package:bloc_architecture/config/components/custom_loader.dart';
import 'package:bloc_architecture/data/exception/execption.dart';
import 'package:bloc_architecture/config/routes/routes_name.dart';
import 'package:bloc_architecture/services/splash/splash_services.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashServices splashServices = SplashServices();

  @override
  void initState() {
    splashServices.isLogin(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          throw NoInternetExecption('No Internet Connection 1');
        },
        child: const Icon(Icons.add),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomLoader(),
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.homeScreen);
                },
                child: Text('Home Screen'),
              ),
            ),
            CustomButton(
              text: 'Login Screen',
              height: 50,
              width: 200,
              onPressed: () {
                Navigator.pushNamed(context, RoutesName.loginScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}
