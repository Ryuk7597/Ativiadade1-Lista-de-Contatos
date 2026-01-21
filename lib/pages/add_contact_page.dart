import 'package:ativ1/models/contact.dart';
import 'package:ativ1/pages/home_page.dart';
import 'package:ativ1/services/api_helper.dart';
import 'package:ativ1/services/database_helper.dart';
import 'package:flutter/material.dart';

class AddContactPage extends StatefulWidget {
  final Contact? contact;
  const AddContactPage({super.key, this.contact});

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final apiUrlController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.contact != null) {
      nameController.text = widget.contact!.name;
      emailController.text = widget.contact!.email;
      phoneController.text = widget.contact!.phone;
      addressController.text = widget.contact!.address;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: nameController,
          decoration: InputDecoration(hintText: "Nome..."),
        ),

        SizedBox(height: 20),
        TextFormField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(hintText: "E-mail..."),
        ),

        SizedBox(height: 20),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(hintText: "Telefone..."),
        ),

        SizedBox(height: 20),
        TextFormField(
          controller: addressController,
          keyboardType: TextInputType.streetAddress,
          decoration: InputDecoration(hintText: "Endereço..."),
        ),

        SizedBox(height: 30),

        Container(
          child: widget.contact == null
          ?
          Column(

            children: [
              SizedBox(height: 50),
              TextFormField(
                controller: apiUrlController,
                decoration: InputDecoration(hintText: "Link da API..."),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () async{
                      List<Contact> apiContacts = await ApiHelper().fetch(
                        apiUrlController.text
                      );
                      for (var apiContact in apiContacts) {
                        await DatabaseHelper.instance.add(apiContact);
                      }
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (BuildContext context){
                          return HomePage();
                        }),
                      );
                    }, 
                    child: Text("Adicionar por API"),
                    ),
                    SizedBox(height: 10,)
                ],
                )
            ],
          )
          : Container()
        ),

        Row(
          children: [
            TextButton(
              onPressed: () async {
                widget.contact?.id != null
                ? 
                await DatabaseHelper.instance.update(
                  Contact(
                    id: widget.contact?.id,
                    name: nameController.text, 
                    email: emailController.text, 
                    phone: phoneController.text, 
                    address: addressController.text
                    )
                )
                :
                await DatabaseHelper.instance.add(
                  Contact(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    address: addressController.text,
                  ),
                );

                setState(() {
                  nameController.clear();
                  emailController.clear();
                  phoneController.clear();
                  addressController.clear();
                });

                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return HomePage();
                    },
                  ),
                );
              },

              child: Text(
                 widget.contact == null ? "Adicionar" : "Salvar"
                 ),
            ),

            TextButton(
              onPressed: () {
                return Navigator.pop(context);
              },
              child: Text("Cancelar"),
            ),
          ],
        ),
      ],
    );
  }
}
