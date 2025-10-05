String? validatePlaceTitle(String? value) {
  // Accept null and empty as invalid
  if (value == null) return 'Title is required.';

  final trimmed = value.trim();
  if (trimmed.isEmpty) return 'Title is required.';
  if (trimmed.length < 3) return 'Title must be at least 3 characters.';
  if (trimmed.length > 100) return 'Title must be at most 100 characters.';
  return null;
}
