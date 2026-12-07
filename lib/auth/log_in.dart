import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/cubit/cubit_login/login_cubit.dart';
import 'package:not/cubit/cubit_login/login_state.dart';
import 'package:not/screens/home.dart';
import 'package:not/widgets/login_header.dart';
import 'package:not/widgets/login_input_field.dart';
import 'package:not/widgets/primary_button.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LoginView();
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();

  void _validateForm() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const Home()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();

        return Scaffold(
          backgroundColor: const Color(0xFFF8F8FC),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LoginHeader(),
                    const SizedBox(height: 22),
                    LoginInputField(
                      label: 'Email',
                      hint: 'name@example.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: cubit.validateEmail,
                    ),
                    const SizedBox(height: 12),
                    LoginInputField(
                      label: 'Password',
                      hint: 'Enter your password',
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      obscureText: !state.isPasswordVisible,
                      suffixIcon: Icon(
                        state.isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF77738D),
                        size: 20,
                      ),
                      suffixTooltip: state.isPasswordVisible
                          ? 'Hide password'
                          : 'Show password',
                      onSuffixPressed: cubit.togglePasswordVisibility,
                      validator: cubit.validatePassword,
                    ),
                    const SizedBox(height: 14),
                    PrimaryButton(label: 'Log In', onPressed: _validateForm),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

