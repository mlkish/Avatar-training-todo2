class RegisterRequest {
  String name;
  String mobile;
  String password;
  String passwordConfirmation;
  String role;

  RegisterRequest({
    required this.name,
    required this.mobile,
    required this.password,
    required this.passwordConfirmation,
    required this.role,
  });
}
