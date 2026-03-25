class AppUser {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final String? mobileNumber;
  final bool? mobileNumberVerified;
  final bool isNew;

  AppUser({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.mobileNumber,
    this.isNew = false,
    this.mobileNumberVerified = false,
  });

  AppUser copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    String? mobileNumber,
    bool? isNew,
    bool? mobileNumberVerified,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isNew: isNew ?? this.isNew,
      mobileNumberVerified: mobileNumberVerified ?? this.isNew,
    );
  }
}
