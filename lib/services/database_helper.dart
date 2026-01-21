import 'dart:io';
import 'package:ativ1/models/contact.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

// Helper que traz as ferramentas para acesso do Banco de Dados
class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  // Realiza a criação do Banco de Dados, caso não exista.
  static Database? _database;
  Future<Database> get database async => _database ??= await _initDatabase();

  // Função que cria o arquivo do Banco de Dados de maneira interna
  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'contacts.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // Função que cria o Banco de Dados em si (SQL)
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contacts(
        id INTEGER PRIMARY KEY,
        name TEXT,
        email TEXT,
        phone TEXT,
        address TEXT
      )
    ''');
  }

  // Create
  Future<int> add(Contact contact) async {
    Database db = await instance.database;
    return await db.insert('contacts', contact.toMap());
  }

  // Read
  Future<List<Contact>> getContacts() async {
    Database db = await instance.database;
    var contacts = await db.query('contacts', orderBy: 'name');
    List<Contact> contactList = contacts.isNotEmpty
        ? contacts.map((c) => Contact.fromMap(c)).toList()
        : [];
    return contactList;
  }

  // Update
  Future<int> update (Contact contact) async {
    Database db = await instance.database;
    return await db.update('contacts', contact.toMap(), where: 'id = ?', whereArgs: [contact.id]);
  }

  // Delete
  Future<int> remove (int id) async {
    Database db = await instance.database;
    return await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }
}
