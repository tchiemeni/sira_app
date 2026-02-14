class UserSira {
  final String id;
  final String name;
  final String email;
  final String role; // 'client' ou 'driver'
  final String? vehicleInfo; // Null si c'est un client

  UserSira({
    required this.id, 
    required this.name, 
    required this.email, 
    required this.role,
    this.vehicleInfo,
  });

  factory UserSira.fromJson(Map<String, dynamic> json) {
    return UserSira(
      id: json['id'].toString(),
      name: json['name'],
      email: json['email'],
      role: json['role'],
      vehicleInfo: json['vehicle_info'],
    );
  }
}