import 'package:flutter/material.dart';

import '../data/sample_users.dart';
import '../models/app_user.dart';
import '../utils/validators.dart';
import 'register_screen.dart';

// The sign in form
class LoginScreen extends StatefulWidget
{
  const LoginScreen({super.key, required this.onLogin});

  // Called with the user when the sign in succeeds
  final ValueChanged<AppUser> onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
{
  final _formKey            = GlobalKey<FormState>();
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();

  bool    _hidePassword = true;
  String? _error;

  @override
  void dispose()
  {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Checks the form and, if it is valid, tries to sign in
  void _submit()
  {
    if (!_formKey.currentState!.validate())
    {
      return;
    }

    final user = findUser(_emailController.text, _passwordController.text);

    if (user == null)
    {
      setState(()
      {
        _error = 'Wrong email or password.';
      });
      return;
    }

    widget.onLogin(user);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context)
  {
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: validateEmail,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.mail_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (value) =>
                        validateRequired(value, 'Enter your password'),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: ()
                        {
                          setState(()
                          {
                            _hidePassword = !_hidePassword;
                          });
                        },
                      ),
                    ),
                  ),

                  // The error shown when the credentials are wrong
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: textTheme.bodyMedium?.copyWith(color: colors.error),
                    ),
                  ],

                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _submit,
                    child: const Text('Sign in'),
                  ),
                  // The link to the registration form
                  TextButton(
                    onPressed: ()
                    {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RegisterScreen(onLogin: widget.onLogin),
                        ),
                      );
                    },
                    child: const Text('Create an account'),
                  ),
                  // A reminder of the demo accounts (temporary)
                  const SizedBox(height: 32),
                  Text(
                    'Demo accounts (password: $demoPassword)\n'
                    'cliente@demo.it  ·  gestore@demo.it',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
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