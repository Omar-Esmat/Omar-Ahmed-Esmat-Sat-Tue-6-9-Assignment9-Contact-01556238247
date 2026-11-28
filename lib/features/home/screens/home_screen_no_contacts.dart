import 'package:contact/core/constants/app_constants.dart';
import 'package:contact/core/constants/assets_paths.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/core/theme/app_fonts.dart';
import 'package:contact/features/home/screens/add_contact_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreenNoContacts extends StatelessWidget {
  const HomeScreenNoContacts({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: Stack(
        children: [
          Positioned(
            top: screenSize.height * 0.05,
            left: screenSize.width * 0.05,
            child: Image.asset(
              AssetsPaths.routeHome,
              height: screenSize.height * 0.05,
            ),
          ),
          Positioned.fill(child: Lottie.asset(AssetsPaths.listAnimation)),
          Positioned(
            top: screenSize.height * 0.7,
            left: screenSize.width * 0.13,
            child: Text(
              AppConstants.homeThereIsNoContactsAddedHere,
              style: goldBold20(weight: .normal),
            ),
          ),
          Positioned(
            bottom: screenSize.height * 0.03,
            right: screenSize.width * 0.05,
            child: SizedBox(
              height: screenSize.height * 0.065,
              width: screenSize.width * 0.15,
              child: FloatingActionButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: AppColors.transparent,
                    barrierColor: AppColors.black,
                    builder: (context) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.viewInsetsOf(context).bottom,
                        ),
                        child: AddContactScreen(),
                      );
                    },
                  );
                },
                backgroundColor: AppColors.gold,
                child: Icon(Icons.add, color: AppColors.darkBlue, size: 25),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
