class ContactModel {
  final String userName;
  final String email;
  final String phoneNumber;
  final String? imagePath;

  ContactModel({
    required this.userName,
    required this.email,
    required this.phoneNumber,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'userName': userName,
      'email': email,
      'phoneNumber': phoneNumber,
      'imagePath': imagePath,
    };
  }

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      userName: map['userName'] as String,
      phoneNumber: map['phoneNumber'] as String,
      email: map['email'] as String,
      imagePath: map['imagePath'] as String?,
    );
  }
}
