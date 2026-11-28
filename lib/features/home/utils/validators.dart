import 'package:contact/core/constants/app_constants.dart';

String? userPhoneValidator(String? value) {
  if (value == null || (value.trim().isEmpty)) {
    return AppConstants.addUserPhonePleaseEnterAPhoneNumber;
  }
  final RegExp egyptPhoneRegex = RegExp(r'^(?:\+20|0020|0)?1[0125][0-9]{8}$');
  if (!egyptPhoneRegex.hasMatch(value.trim())) {
    return AppConstants.addUserPhoneEnterAValidEgyptionPhoneNumber;
  }
  return null;
}

String? userNameValidator(String? value) {
  if (value == null || (value.trim().isEmpty)) {
    return AppConstants.addUserPhonePleaseEnterUserName;
  }
  final RegExp userNameRegex = RegExp(r'^[a-zA-Z\u0600-\u06FF\s]{2,40}$');
  if (!userNameRegex.hasMatch(value.trim())) {
    return AppConstants.addUserPhoneEnterAValidUserName;
  }
  return null;
}

String? emailValidator(String? value) {
  if (value == null || (value.trim().isEmpty)) {
    return AppConstants.addUserPhonePleaseEnterEmail;
  }
  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  if (!emailRegex.hasMatch(value.trim())) {
    return AppConstants.addUserPhonePleaseEnterAValidEmail;
  }
  return null;
}
