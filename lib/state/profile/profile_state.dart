part of 'profile_bloc.dart';

class ProfileState extends Equatable {
  TextEditingController? email;
  TextEditingController? firstName;
  TextEditingController? lastName;
  TextEditingController? nickName;
  TextEditingController? dateOfBirth;
  TextEditingController? country;
  TextEditingController? telephone;
  String? gender;

  late File? pickedImage;
  late ImagePicker picker;

  ProfileState({ImagePicker? picker, this.pickedImage, String? gender}) {
    email ??= TextEditingController(text: "");
    firstName ??= TextEditingController(text: "");
    lastName ??= TextEditingController(text: "");
    nickName ??= TextEditingController(text: "");
    dateOfBirth ??= TextEditingController(text: "");
    country ??= TextEditingController(text: "");
    telephone ??= TextEditingController(text: "");
    this.picker = picker ?? ImagePicker();
  }

  ProfileState copyWith({User? currentUser, ImagePicker? picker, File? pickedImage, String? gender}) => ProfileState(
        picker: picker ?? this.picker,
        pickedImage: pickedImage ?? this.pickedImage,
        gender: gender ?? this.gender,
      );

  @override
  List get props => [email, firstName, lastName, nickName, dateOfBirth, gender, country, telephone, picker, pickedImage];
}
