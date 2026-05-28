// lib/models/user_model.dart

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String photoUrl;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.phone = '',
    this.address = '',
    this.city = '',
    this.photoUrl = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert to Firestore map
  Map<String, dynamic> toMap() => {
    'uid':       uid,
    'name':      name,
    'email':     email,
    'phone':     phone,
    'address':   address,
    'city':      city,
    'photoUrl':  photoUrl,
    'createdAt': createdAt.toIso8601String(),
  };

  // Create from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
    uid:       m['uid']       ?? '',
    name:      m['name']      ?? '',
    email:     m['email']     ?? '',
    phone:     m['phone']     ?? '',
    address:   m['address']   ?? '',
    city:      m['city']      ?? '',
    photoUrl:  m['photoUrl']  ?? '',
    createdAt: m['createdAt'] != null
        ? DateTime.tryParse(m['createdAt']) ?? DateTime.now()
        : DateTime.now(),
  );

  // Copy with updated fields
  UserModel copyWith({
    String? name,
    String? phone,
    String? address,
    String? city,
    String? photoUrl,
  }) => UserModel(
    uid:       uid,
    name:      name      ?? this.name,
    email:     email,
    phone:     phone     ?? this.phone,
    address:   address   ?? this.address,
    city:      city      ?? this.city,
    photoUrl:  photoUrl  ?? this.photoUrl,
    createdAt: createdAt,
  );
}
