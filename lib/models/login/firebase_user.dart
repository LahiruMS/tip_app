class FirebaseUserModel {
  final String uid;
  final String displayName;
  final String email;
  final String photoURL;
  final String phoneNumber;
  final bool isEmailVerified;
  final String providerId;

  FirebaseUserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.photoURL,
    required this.phoneNumber,
    required this.isEmailVerified,
    required this.providerId,
  });

  factory FirebaseUserModel.fromFirebaseUser(user) {
    return FirebaseUserModel(
      uid: user.uid,
      displayName: user.displayName ?? '',
      email: user.email ?? '',
      photoURL: user.photoURL ?? '',
      phoneNumber: user.phoneNumber ?? '',
      isEmailVerified: user.emailVerified,
      providerId:
          user.providerData.isNotEmpty ? user.providerData[0].providerId : '',
    );
  }
}
