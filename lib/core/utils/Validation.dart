String? validateNotEmpty(String? value, String fieldName) {
  if(value == null || value.trim().isEmpty) {
    return "Please enter your $fieldName";
  }
  return null;
}
