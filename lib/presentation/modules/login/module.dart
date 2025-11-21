import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../widget/widget_controller_builder.dart';
import 'controller.dart';

class LoginModule extends StatelessWidget {
  const LoginModule({super.key});

  static Widget page() {
    return const Scaffold(
      body: SafeArea(
        child: LoginModule(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return WidgetControllerBuilder(
      create: (_) => LoginController(),
      builder: (context, __) {
        final controller = context.watch<LoginController>();

        return Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: controller.emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) => value!.isEmpty ? 'Enter email' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller.passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (value) =>
                      value!.isEmpty ? 'Enter password' : null,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.login();
                    }
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
