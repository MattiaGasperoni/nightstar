import 'package:flutter/material.dart';

import '../models/app_user.dart';
import 'login_screen.dart';

// The Account tab: a sign in button for guests, the profile for signed in users
class AccountScreen extends StatelessWidget
{
  const AccountScreen({
    super.key,
    required this.user,
    required this.onLogin,
    required this.onLogout,
  });

  // The signed in user, or null if nobody is signed in
  final AppUser? user;
  final ValueChanged<AppUser> onLogin;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: user == null
              ? _buildGuest(context)
              : _buildProfile(context, user!),
        ),
      ),
    );
  }

  /// What a guest sees: an invitation to sign in
  Widget _buildGuest(BuildContext context)
  {
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.person_outline, size: 64, color: colors.primary),
        const SizedBox(height: 16),
        Text('You are not signed in', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          'Sign in to manage your account.',
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: ()
          {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LoginScreen(onLogin: onLogin),
              ),
            );
          },
          child: const Text('Sign in'),
        ),
      ],
    );
  }

  /// What a signed in user sees: name, email, role and the sign out button
  Widget _buildProfile(BuildContext context, AppUser user)
  {
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: colors.primary,
          child: Text(
            user.displayName[0].toUpperCase(),
            style: textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
        ),
        const SizedBox(height: 16),
        Text(user.displayName, style: textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          user.email,
          style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Chip(label: Text(user.role.label)),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}