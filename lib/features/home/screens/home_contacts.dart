import 'package:contact/core/constants/assets_paths.dart';
import 'package:contact/core/routes/app_routes.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/features/home/screens/add_contact_screen.dart';
import 'package:contact/features/home/widgets/contact_card.dart';
import 'package:contact/features/models/contact_model.dart';
import 'package:contact/features/models/contacts_storage.dart';
import 'package:flutter/material.dart';

class HomeContacts extends StatefulWidget {
  const HomeContacts({super.key});

  @override
  State<HomeContacts> createState() => _HomeContactsState();
}

class _HomeContactsState extends State<HomeContacts> {
  List<ContactModel> contacts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future<void> loadContacts() async {
    final data = await ContactsStorage.getContacts();

    if (!mounted) return;

    setState(() {
      contacts = data;
      isLoading = false;
    });
  }

  Future<void> deleteContact(int index) async {
    await ContactsStorage.deleteContact(index);

    final updatedContacts = await ContactsStorage.getContacts();

    if (!mounted) return;

    setState(() {
      contacts = updatedContacts;
    });

    if (contacts.isEmpty) {
      Navigator.pushReplacementNamed(context, AppRoutes.homeNoContacts);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: Stack(
        children: [
          Positioned.fill(
            top: screenSize.height * 0.12,
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: EdgeInsets.only(
                      left: screenSize.width * 0.05,
                      right: screenSize.width * 0.05,
                      bottom: screenSize.height * 0.05,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.62,
                        ),
                    itemCount: contacts.length,
                    itemBuilder: (context, index) {
                      return Center(
                        child: ContactCard(
                          contact: contacts[index],
                          onDelete: () async {
                            await deleteContact(index);
                          },
                        ),
                      );
                    },
                  ),
          ),

          Positioned(
            top: screenSize.height * 0.05,
            left: screenSize.width * 0.05,
            child: Image.asset(
              AssetsPaths.routeHome,
              height: screenSize.height * 0.05,
            ),
          ),

          Positioned(
            bottom: screenSize.height * 0.03,
            right: screenSize.width * 0.03,
            child: contacts.length < 6
                ? Column(
                    spacing: 12,
                    children: [
                      SizedBox(
                        height: screenSize.height * 0.065,
                        width: screenSize.width * 0.15,
                        child: FloatingActionButton(
                          backgroundColor: AppColors.red,
                          onPressed: _onRemoveLastContactButtonPress,
                          child: Icon(
                            Icons.delete,
                            color: AppColors.white,
                            size: 25,
                          ),
                        ),
                      ),

                      SizedBox(
                        height: screenSize.height * 0.065,
                        width: screenSize.width * 0.15,
                        child: FloatingActionButton(
                          backgroundColor: AppColors.gold,
                          onPressed: _onAddContactButtonPress,
                          child: Icon(
                            Icons.add,
                            color: AppColors.darkBlue,
                            size: 25,
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox(
                    height: screenSize.height * 0.065,
                    width: screenSize.width * 0.15,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.red,
                      onPressed: _onRemoveLastContactButtonPress,
                      child: Icon(
                        Icons.delete,
                        color: AppColors.white,
                        size: 25,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _onAddContactButtonPress() {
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
  }

  Future<void> _onRemoveLastContactButtonPress() async {
    if (contacts.isEmpty) return;

    await deleteContact(contacts.length - 1);
  }
}
