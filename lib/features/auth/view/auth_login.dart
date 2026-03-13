import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/text_field_component.dart';
import 'package:flutter_application_1/core/widgets/text_logo.dart';
import 'package:flutter_application_1/features/auth/view/auth_signup.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_application_1/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthLogin extends StatefulWidget {
  const AuthLogin({super.key});

  @override
  State<AuthLogin> createState() => _AuthLoginState();
}

class _AuthLoginState extends State<AuthLogin> {
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double hei = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: key,
            child: Column(
              children: [
                SizedBox(height: hei * .2),
                Image.asset("assets/Instagram Logo.png"),
                SizedBox(height: 20),
                TextFieldComponent(
                  hent: "Email",
                  controller: email,
                  validation: (value) {
                    if (value == null || value.isEmpty) {
                      return "required is Email";
                    } else if (value.length < 6) {
                      return "email less than 6 ";
                    }else if (!value.contains("@")){
                      return"not @";

                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFieldComponent(
                  isPassword: true,

                  hent: "Password",
                  controller: password,
                  validation: (value) {
                    if (value == null || value.isEmpty) {
                      return "required is Password";
                    } else if (value.length < 6) {
                      return "Password less than 6 ";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Spacer(),
                    Text(
                      "Forgot password?",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                BlocConsumer<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: state is AuthLoading
                          ? null
                          : () {
                              if (key.currentState!.validate()) {
                                context.read<AuthCubit>().login(
                                  email.text,
                                  password.text,
                                );
                              }
                            },
                      child: state is AuthLoading
                          ? Center(child: CircularProgressIndicator())
                          : TextLogo(),
                    );
                  },
                  listener: (context, state) {
                    if (state is AuthSucess) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => HomeScreen()),
                        (route) => false,
                      );
                    } else if (state is AuthError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("error ${state.message}")),
                      );
                    }
                  },
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/Icon.png"),
                    SizedBox(width: 5),
                    Text(
                      "Log in with Facebook",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text("OR"),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (_) => AuthSignup()));
                  },
                  child: Text("Don't have an account? Sign up."),
                ),
                SizedBox(height: hei * .14),
                Text("Instagram from Facebook"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
