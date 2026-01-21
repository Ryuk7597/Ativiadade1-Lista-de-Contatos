import 'package:ativ1/models/contact.dart';
import 'package:ativ1/pages/add_contact_page.dart';
import 'package:flutter/material.dart';

class ContactDialog {
  static Future<Contact?> open(BuildContext context, {Contact? contact}) {
    return showDialog<Contact>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(contact == null ? "Adicionar Contato" : "Editar Contato"),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [AddContactPage(contact: contact,)],
          ),
          insetPadding: EdgeInsets.all(30),
        );
      },
    );
  }
}
