import 'dart:convert';

import 'package:contact/features/models/contact_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactsStorage {
  static const String _contactKey = 'contacts';

  static Future<void> saveContacts(List<ContactModel> contacts) async {
    final prefs = await SharedPreferences.getInstance();
    final contactsJson = contacts.map((contact) => contact.toMap()).toList();
    final encodedData = jsonEncode(contactsJson);
    await prefs.setString(_contactKey, encodedData);
  }

  static Future<List<ContactModel>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_contactKey);
    if (data == null) {
      return [];
    }
    final decodeData = jsonDecode(data) as List;
    return decodeData.map((contact) {
      return ContactModel.fromMap(Map<String, dynamic>.from(contact));
    }).toList();
  }

  static Future<void> addContact(ContactModel contact) async {
    final contacts = await getContacts();
    contacts.add(contact);
    await saveContacts(contacts);
  }

  static Future<void> deleteContact(int index) async {
    final contacts = await getContacts();
    if (index < 0 || index >= contacts.length) {
      return;
    }
    contacts.removeAt(index);
    await saveContacts(contacts);
  }
}
