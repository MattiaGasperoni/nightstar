/// Checks that the field is not empty
String? validateRequired(String? value, String message)
{
  if (value == null || value.trim().isEmpty)
  {
    return message;
  }

  return null;
}

/// Checks that the text looks like an email address
String? validateEmail(String? value)
{
  final text = value?.trim() ?? '';

  if (text.isEmpty)
  {
    return 'Enter your email';
  }

  final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!emailPattern.hasMatch(text))
  {
    return 'Enter a valid email address';
  }

  return null;
}

/// Checks the name chosen during the registration
String? validateDisplayName(String? value)
{
  final text = value?.trim() ?? '';

  if (text.length < 2)
  {
    return 'Enter at least 2 characters';
  }
  if (text.length > 60)
  {
    return 'Use at most 60 characters';
  }

  return null;
}

/// Checks the password chosen during the registration
String? validateNewPassword(String? value)
{
  if (value == null || value.isEmpty)
  {
    return 'Choose a password';
  }
  if (value.length < 6)
  {
    return 'Use at least 6 characters';
  }

  return null;
}