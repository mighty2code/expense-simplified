class ProfileUpdateRequest {
  final String name;
  final String gender;
  final DateTime dob;
  final double weight;
  final double height;
  final String? profilePic; // optional

  ProfileUpdateRequest({
    required this.name,
    required this.gender,
    required this.dob,
    required this.weight,
    required this.height,
    this.profilePic,
  });

  Map<String, dynamic> toJson() {
    final data = {
      'name': name,
      'gender': gender,
      'dob': dob.toIso8601String(),
      'weight': weight,
      'height': height,
    };

    // Only add profilePic if it's not null
    if (profilePic != null) {
      data['profilePic'] = profilePic as Object;
    }

    return data;
  }
}
