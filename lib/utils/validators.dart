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