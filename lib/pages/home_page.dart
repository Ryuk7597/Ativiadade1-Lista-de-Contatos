import 'package:ativ1/models/contact_dialog.dart';
import 'package:ativ1/pages/list_of_contacts.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de Contatos"),
        automaticallyImplyLeading: false, 
      ),
      body:ListOfContacts(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          ContactDialog.open(context);
        },
      ),
    );
  }
}
