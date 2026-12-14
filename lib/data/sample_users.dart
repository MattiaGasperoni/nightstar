import '../models/app_user.dart';

// Demo accounts, used until we have a real authentication.
// All of them share the same password.
const String demoPassword = 'password123';

const List<AppUser> sampleUsers = 
[
  AppUser(
    id: 'u1',
    email: 'cliente@demo.it',
    displayName: 'Giulia Rossi',
    role: UserRole.customer,
  ),
  AppUser(
    id: 'u2',
    email: 'gestore@demo.it',
    displayName: 'Club Aurora',
    role: UserRole.manager,
  ),
];

/// Returns the user with this email and password, or null if they don't match
AppUser? findUser(String email, String password)
{
  if (password != demoPassword)
  {
    return null;
  }

  final cleanEmail = email.trim().toLowerCase();

  for (final user in sampleUsers)
  {
    if (user.email == cleanEmail)
    {
      return user;
    }
  }

  return null;
}