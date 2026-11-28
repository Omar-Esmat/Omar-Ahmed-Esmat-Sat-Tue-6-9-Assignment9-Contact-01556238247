import 'dart:io';

import 'package:contact/core/constants/app_constants.dart';
import 'package:contact/core/constants/assets_paths.dart';
import 'package:contact/core/routes/app_routes.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/core/theme/app_fonts.dart';
import 'package:contact/core/widgets/elevated_button_styled.dart';
import 'package:contact/core/widgets/text_field_styled.dart';
import 'package:contact/features/home/utils/validators.dart';
import 'package:contact/features/models/contact_model.dart';
import 'package:contact/features/models/contacts_storage.dart';
import 'package:contact/features/models/image_picker_service.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});
  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController userEmailController = TextEditingController();
  final TextEditingController userPhoneController = TextEditingController();
  String? imagePath;
  Color imageContainerBorderColor = AppColors.gold;

  @override
  void dispose() {
    userNameController.dispose();
    userEmailController.dispose();
    userPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.sizeOf(context);
    return Form(
      key: formKey,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkBlue,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: SingleChildScrollView(
            child: Column(
              spacing: screenSize.height * 0.01,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Container(
                      height: screenSize.height * 0.17,
                      width: screenSize.width * 0.4,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(color: imageContainerBorderColor),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(30),
                        child: GestureDetector(
                          onTap: pickImage,
                          child: imagePath != null
                              ? Image(
                                  image: FileImage(File(imagePath!)),
                                  fit: .cover,
                                )
                              : Lottie.asset(
                                  AssetsPaths.imagePicker,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: 6,
                        children: [
                          ValueListenableBuilder<TextEditingValue>(
                            valueListenable: userNameController,
                            builder: (context, value, child) {
                              return Text(
                                value.text.isEmpty
                                    ? AppConstants.addUserUserName
                                    : value.text,
                                style: goldMedium10(size: 16),
                              );
                            },
                          ),
                          Divider(color: AppColors.gold),
                          ValueListenableBuilder(
                            valueListenable: userEmailController,
                            builder: (context, value, child) {
                              return Text(
                                value.text.isEmpty
                                    ? AppConstants.addUserExampleEmailCom
                                    : value.text,
                                style: goldMedium10(size: 16),
                              );
                            },
                          ),
                          Divider(color: AppColors.gold),
                          ValueListenableBuilder(
                            valueListenable: userPhoneController,
                            builder: (context, value, child) {
                              return Text(
                                value.text.isEmpty
                                    ? AppConstants.addUserPhoneNumberExample
                                    : value.text,
                                style: goldMedium10(size: 16),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                TextFieldStyled(
                  hint: AppConstants.homeEnterUserName,
                  controller: userNameController,
                  validator: userNameValidator,
                ),
                TextFieldStyled(
                  hint: AppConstants.homeEnterUserEmail,
                  controller: userEmailController,
                  validator: emailValidator,
                ),
                TextFieldStyled(
                  hint: AppConstants.homeEnterUserPhone,
                  controller: userPhoneController,
                  validator: userPhoneValidator,
                ),
                ElevatedButtonStyled(
                  onTap: onElevatedButtonPress,
                  text: AppConstants.homeEnterUser,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pickImage() async {
    final result = await ImagePickerService.pickAndSaveImage();

    if (result == null) return;

    setState(() {
      imagePath = result;
      imageContainerBorderColor = AppColors.gold;
    });
  }

  Future<void> onElevatedButtonPress() async {
    if (!formKey.currentState!.validate()) return;

    if (imagePath == null || imagePath!.isEmpty) {
      setState(() {
        imageContainerBorderColor = AppColors.red;
      });
      return;
    }

    ContactModel contactModel = ContactModel(
      userName: userNameController.text,
      email: userEmailController.text,
      phoneNumber: userPhoneController.text,
      imagePath: imagePath,
    );

    await ContactsStorage.addContact(contactModel);

    Navigator.pushReplacementNamed(context, AppRoutes.homeWithContacts);
  }
}
