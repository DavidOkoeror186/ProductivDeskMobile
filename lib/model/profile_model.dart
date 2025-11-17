import 'dart:io';

class ProfileModel {
  final String id;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String emailAddress;
  final String? country;
  final File? profilePhoto;
  final String gender;
  final DateTime doB;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
     this.phoneNumber,
    required this.emailAddress,
    this.country,
     this.profilePhoto,
    required this.doB,
    required this.gender,
    this.createdAt,
    this.updatedAt,
  });

  ProfileModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? emailAddress,
    String? country,
    File? profilePhoto,
    DateTime? doB,
    String? gender,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      emailAddress: emailAddress ?? this.emailAddress,
      country: country ?? this.country,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      doB: doB ?? this.doB,
      gender: gender ?? this.gender,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
