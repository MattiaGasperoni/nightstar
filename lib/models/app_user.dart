// The role of a user: a normal customer or the manager of a venue
enum UserRole
{
  customer('Customer'),
  manager('Venue manager');

  const UserRole(this.label);

  // The label of the role, used for display purposes
  final String label;
}

// A user of the app
class AppUser
{
  final String   id;
  final String   email;
  final String   displayName;
  final UserRole role;

  const AppUser(
  {
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
  });

  // True if the user manages a venue
  bool get isManager => role == UserRole.manager;
}