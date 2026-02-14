class CustomerProfile {
  final String phoneNumber;
  final String dateOfBirth;
  final bool emailVerified;

  CustomerProfile({
    required this.phoneNumber,
    required this.dateOfBirth,
    required this.emailVerified,
  });

  factory CustomerProfile.fromJson(Map<String, dynamic> profile) {
    return CustomerProfile(
      phoneNumber: profile['phone_number'],
      dateOfBirth: profile['dateOfBirth'],
      emailVerified: profile['emailVerified'],
    );
  }
}

class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String username;
  final String role;
  final CustomerProfile profile;

  User({
    required this.firstName,
    required this.id,
    required this.lastName,
    required this.email,
    required this.username,
    required this.role,
    required this.profile,
  });

  factory User.fromJson(Map<String, dynamic> data) {
    CustomerProfile profile = CustomerProfile.fromJson(data['profile']);
    return User(
      firstName: data['first_name'],
      id: data['id'],
      lastName: data['last_name'],
      email: data['email'],
      username: data['username'],
      role: data['role'],
      profile: profile,
    );
  }
}
