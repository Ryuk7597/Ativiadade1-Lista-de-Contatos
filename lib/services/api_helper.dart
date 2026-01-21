import 'dart:convert';

import 'package:ativ1/models/contact.dart';
import 'package:http/http.dart' as http;

class ApiHelper {
  Future<List<Contact>> fetch(String userUrl) async{
    var url = Uri.parse(userUrl);
    var response = await http.get(url);
    final List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList.map((e) => Contact.fromMap(e)).toList();
  }
}