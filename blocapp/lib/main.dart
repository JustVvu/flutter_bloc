import 'package:blocapp/bloc/contact/contact_bloc.dart';
import 'package:blocapp/bloc/login/login_bloc.dart';
import 'package:blocapp/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginBloc()),
        BlocProvider(create: (context) => ContactBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BLoC App',
        home: LoginScreen(),
      ),
    );
  }
}
