import '../models/app_user.dart';

// Demo accounts, used until we have a real authentication.
// The two demo accounts share the same password.
const String demoPassword = 'password123';

// The code needed to register as a venue manager.
// In the real app this check will be done by the server, not by the client.
const String managerInviteCode = 'NIGHT-DEV';

// A user together with his password (only for this temporary version)
class _Account
{
  const _Account(this.user, this.password);

  final AppUser user;
  final String  password;
}

// All the accounts. New registrations are added here, in memory.
final List<_Account> _accounts = 
[
  const _Account(
    AppUser(
      id: 'u1',
      email: 'cliente@demo.it',
      displayName: 'Giulia Rossi',
      role: UserRole.customer,
    ),
    demoPassword,
  ),
  const _Account(
    AppUser(
      id: 'u2',
      email: 'gestore@demo.it',
      displayName: 'Club Aurora',
      role: UserRole.manager,
    ),
    demoPassword,
  ),
];

/// Returns the user with this email and password, or null if they don't match
AppUser? findUser(String email, String password)
{
  final cleanEmail = email.trim().toLowerCase();

  for (final account in _accounts)
  {
    if (account.user.email == cleanEmail && account.password == password)
    {
      return account.user;
    }
  }

  return null;
}

/// True if an account with this email already exists
bool emailExists(String email)
{
  final cleanEmail = email.trim().toLowerCase();

  return _accounts.any((account) => account.user.email == cleanEmail);
}

/// True if the code is the one that allows to register as a venue manager
bool isValidInviteCode(String code)
{
  return code.trim().toUpperCase() == managerInviteCode;
}

/// Creates a new account and returns the new user
AppUser registerUser({
  required String   displayName,
  required String   email,
  required String   password,
  required UserRole role,
})
{
  final user = AppUser(
    id: 'u${_accounts.length + 1}',
    email: email.trim().toLowerCase(),
    displayName: displayName.trim(),
    role: role,
  );

  _accounts.add(_Account(user, password));

  return user;
}