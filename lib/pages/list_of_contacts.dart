import 'package:ativ1/models/contact.dart';
import 'package:ativ1/models/contact_dialog.dart';
import 'package:ativ1/services/database_helper.dart';
import 'package:flutter/material.dart';

// Corpo da Lista de Contatos
class ListOfContacts extends StatefulWidget {
  const ListOfContacts({super.key});

  @override
  State<ListOfContacts> createState() => _ListOfContactsState();
}

class _ListOfContactsState extends State<ListOfContacts> {
  @override
  Widget build(BuildContext context) {
    // Construção do Builder para recolher os dados do Banco de Dados
    return FutureBuilder<List<Contact>>(
      future: DatabaseHelper.instance.getContacts(),
      builder: (BuildContext context, AsyncSnapshot<List<Contact>> snapshot) {
        // Checando se a requisição ainda não retornou um valor nulo...
        debugPrint(snapshot.data.toString());
        if (!snapshot.hasData) {
          return Center(
            child: Text(
              "Carregando...",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),
            ),
          );
        }
        // Atribuindo a esta variável os dados do snapshot (banco de dados)
        final contacts = snapshot.data!;
        debugPrint(contacts.toString());
        return contacts.isEmpty
            ? Center(
                child: Text(
                  "Nenhum contato cadastrado.", // Se vazio, retorna essa mensagem!
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),
                ),
              )
            : ListView.separated(
                // Senão, retorna a Lista
                itemCount: contacts.length,
                itemBuilder: (BuildContext content, int index) {
                  // Atribui a essa variável contact, o valor atual do vetor nesse index.
                  final contact = contacts[index];
                  return ListTile(
                    title: Text(contact.name),
                    subtitle: Text( // Acrescentando um subtitulo para ficar melhor!
                      "${contact.phone} \n${contact.email}",
                    ),
                    // Ao clicar em cima do Contato....
                    onTap: () {
                      // Passando o objeto, indicando a edição!
                      ContactDialog.open(context, contact: contact);
                    },
                    leading: Icon(Icons.person),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          // Ao clicar no botão de editar....
                          onPressed: () {
                            // Passando o objeto, indicando a edição!
                            ContactDialog.open(context, contact: contact);
                          },
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          // Ao clicar no botão de remover...
                          onPressed: () {
                            setState(() {
                              // Ele é removido, passando o id!
                              DatabaseHelper.instance.remove(contact.id!);
                            });
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext content, int index) {
                  return Divider();
                },
              );
      },
    );
  }
}
