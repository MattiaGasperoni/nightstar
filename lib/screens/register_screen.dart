import 'package:flutter/material.dart';

import '../data/sample_users.dart';
import '../models/app_user.dart';
import '../utils/validators.dart';

// The registration form
class RegisterScreen extends StatefulWidget
{
  const RegisterScreen({super.key, required this.onLogin});

  // Called with the new user when the registration succeeds
  final ValueChanged<AppUser> onLogin;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
{
  final _formKey                   = GlobalKey<FormState>();
  final _nameController            = TextEditingController();
  final _emailController           = TextEditingController();
  final _passwordController        = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _inviteCodeController      = TextEditingController();

  UserRole _role         = UserRole.customer;
  bool     _hidePassword = true;
  String?  _error;

  @override
  void dispose()
  {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _inviteCodeController.dispose();
    super.dispose();
  }

  /// Checks the form and, if it is valid, creates the account
  void _submit()
  {
    if (!_formKey.currentState!.validate())
    {
      return;
    }

    if (emailExists(_emailController.text))
    {
      setState(()
      {
        _error = 'An account with this email already exists.';
      });
      return;
    }

    // Only who has the invite code can become a venue manager
    if (_role == UserRole.manager && !isValidInviteCode(_inviteCodeController.text))
    {
      setState(()
      {
        _error = 'Invalid invite code.';
      });
      return;
    }

    final user = registerUser(
      displayName: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      role: _role,
    );

    widget.onLogin(user);

    // Go back to the main screen, closing both the registration and the login
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context)
  {
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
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
                  // Who is registering: a customer or a venue manager
                  Text('I am a', style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  SegmentedButton<UserRole>(
                    segments: [
                      for (final role in UserRole.values)
                        ButtonSegment(value: role, label: Text(role.label)),
                    ],
                    selected: {_role},
                    onSelectionChanged: (selection)
                    {
                      setState(()
                      {
                        _role  = selection.first;
                        _error = null;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    validator: validateDisplayName,
                    decoration: InputDecoration(
                      labelText: _role == UserRole.manager
                          ? 'Venue name'
                          : 'Your name',
                      prefixIcon: const Icon(Icons.badge_outlined),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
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
                    textInputAction: TextInputAction.next,
                    validator: validateNewPassword,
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
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _hidePassword,
                    textInputAction: _role == UserRole.manager
                        ? TextInputAction.next
                        : TextInputAction.done,
                    onFieldSubmitted: (_)
                    {
                      if (_role == UserRole.customer)
                      {
                        _submit();
                      }
                    },
                    validator: (value)
                    {
                      if (value != _passwordController.text)
                      {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Confirm password',
                      prefixIcon: Icon(Icons.lock_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  // The invite code is needed only by venue managers
                  if (_role == UserRole.manager) ...[
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _inviteCodeController,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      validator: (value) =>
                          validateRequired(value, 'Enter the invite code'),
                      decoration: const InputDecoration(
                        labelText: 'Invite code',
                        prefixIcon: Icon(Icons.vpn_key_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],

                  // The error shown when the registration is refused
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
                    child: const Text('Create account'),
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