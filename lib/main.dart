import 'package:contact/core/routes/app_routes.dart';
import 'package:contact/features/home/screens/home_contacts.dart';
import 'package:contact/features/home/screens/home_screen_no_contacts.dart';
import 'package:flutter/material.dart';

import 'package:contact/features/models/contacts_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final contacts = await ContactsStorage.getContacts();

  runApp(MyApp(isContactsEmpty: contacts.isEmpty));
}

class MyApp extends StatelessWidget {
  final bool isContactsEmpty;

  const MyApp({super.key, required this.isContactsEmpty});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: isContactsEmpty
          ? AppRoutes.homeNoContacts
          : AppRoutes.homeWithContacts,

      routes: {
        AppRoutes.homeNoContacts: (_) => HomeScreenNoContacts(),
        AppRoutes.homeWithContacts: (_) => HomeContacts(),
      },
    );
  }
}
