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
    email ??= TextEditingController(text: "ranjana.deshan123@gmail.com");
    firstName ??= TextEditingController(text: "Rasanjana");
    lastName ??= TextEditingController(text: "Deshan");
    nickName ??= TextEditingController(text: "rasanjana_deshan");
    dateOfBirth ??= TextEditingController(text: "20-05-2023");
    country ??= TextEditingController(text: "Sri Lanka");
    telephone ??= TextEditingController(text: "714939279");
    this.picker = picker ?? ImagePicker();
  }

  ProfileState copyWith({ImagePicker? picker, File? pickedImage, String? gender}) => ProfileState(picker: picker ?? this.picker, pickedImage: pickedImage ?? this.pickedImage, gender: gender ?? this.gender);

  @override
  List get props => [email, firstName, lastName, nickName, dateOfBirth, gender, country, telephone, picker, pickedImage];
}
