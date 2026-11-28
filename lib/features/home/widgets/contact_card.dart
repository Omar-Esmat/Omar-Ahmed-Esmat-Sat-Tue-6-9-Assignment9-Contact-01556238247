import 'dart:io';

import 'package:contact/core/constants/assets_paths.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/core/theme/app_fonts.dart';
import 'package:contact/features/models/contact_model.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact, required this.onDelete});

  final ContactModel contact;
  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: AppColors.gold,
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(File(contact.imagePath!), fit: BoxFit.cover),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(contact.userName, style: blueMedium14()),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  spacing: 12,
                  children: [
                    Row(
                      spacing: 9,
                      children: [
                        Image.asset(AssetsPaths.icEmail),
                        Text(contact.email, style: blueMedium14(size: 10)),
                      ],
                    ),
                    Row(
                      spacing: 9,
                      children: [
                        Image.asset(AssetsPaths.icPhone),
                        Text(
                          '+2${contact.phoneNumber}',
                          style: blueMedium14(size: 10),
                        ),
                      ],
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          await onDelete();
                        },
                        child: Row(
                          mainAxisAlignment: .center,
                          spacing: 6,
                          children: [
                            Icon(
                              Icons.delete,
                              color: AppColors.white,
                              size: 15,
                            ),
                            Text(
                              'Delete',
                              style: goldMedium10(color: AppColors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
