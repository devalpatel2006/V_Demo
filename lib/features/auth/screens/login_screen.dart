import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vdemo/core/constants/app_colors.dart';
import 'package:vdemo/core/constants/app_images.dart';
import 'package:vdemo/core/widgets/app_button.dart';
import 'package:vdemo/features/auth/bloc/login_bloc.dart';
import 'package:vdemo/features/auth/bloc/login_event.dart';
import 'package:vdemo/features/auth/bloc/login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => LoginBloc(), child: const LoginForm());
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Center(
          child: SingleChildScrollView(
            child: BlocConsumer<LoginBloc, LoginState>(
              listener: (context, state) {
                if (state.isSuccess) {
                  Navigator.pushReplacementNamed(context, '/users');
                }
                if (state.isFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Login Failed")));
                }
              },
              builder: (context, state) {
                return Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(AppImages.logo),
                        maxRadius: 80.r,
                      ),
                      SizedBox(height: 40.h),
                      // Email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: "Email",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Enter email";
                          if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value))
                            return "Enter valid email";
                          return null;
                        },
                        onChanged: (value) => context.read<LoginBloc>().add(
                          LoginEmailChanged(value),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      // Password
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "Password",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Enter password";
                          return null;
                        },
                        onChanged: (value) => context.read<LoginBloc>().add(
                          LoginPasswordChanged(value),
                        ),
                      ),
                      const SizedBox(height: 24),

                      state.isSubmitting
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            )
                          : AppButton(
                              text: "Login",
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<LoginBloc>().add(
                                    LoginSubmitted(),
                                  );
                                }
                              },
                            ),
                      if (state.isFailure)
                        const Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Text(
                            "Login Failed",
                            style: TextStyle(color: AppColors.red),
                          ),
                        ),
                      if (state.isSuccess)
                        FutureBuilder(
                          future: Future.delayed(Duration.zero, () {
                            Navigator.pushReplacementNamed(context, '/Users');
                          }),
                          builder: (_, __) => const SizedBox.shrink(),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
