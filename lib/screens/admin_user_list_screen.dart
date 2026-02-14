import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sira_app/models/user_model.dart';
import 'package:http/http.dart' as http;

class UserListScreen extends StatelessWidget {
  Future<List<UserSira>> _getUsers() async {
    final response = await http.get(Uri.parse('https://smartpricing-api.onrender.com/users'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body)['users'];
      return data.map((u) => UserSira.fromJson(u)).toList();
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Utilisateurs enregistrés")),
      body: FutureBuilder<List<UserSira>>(
        future: _getUsers(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final user = snapshot.data![index];
              return ListTile(
                leading: Icon(user.role == 'client' ? Icons.person : Icons.drive_eta),
                title: Text(user.name),
                subtitle: Text(user.email),
                trailing: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: user.role == 'client' ? Colors.blue[100] : Colors.green[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(user.role.toUpperCase(), style: TextStyle(fontSize: 10)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}