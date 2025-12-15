import 'package:flutter_application_1/B13/Login_api.dart';

import 'package:flutter/material.dart';

class profile extends StatelessWidget {
  final int userId;

  const profile({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Thông tin người dùng"),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder(
        future: loginApi.getUserById(userId),
        builder: (context, snap) {
          if (!snap.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          var user = snap.data!;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(user["image"]),
                ),
                SizedBox(height: 20),
                Text("ID: ${user["id"]}", style: TextStyle(fontSize: 20)),
                Text(
                  "Username: ${user["username"]}",
                  style: TextStyle(fontSize: 20),
                ),
                Text("Email: ${user["email"]}", style: TextStyle(fontSize: 20)),
                Text(
                  "Họ: ${user["firstName"]}",
                  style: TextStyle(fontSize: 20),
                ),
                Text(
                  "Tên: ${user["lastName"]}",
                  style: TextStyle(fontSize: 20),
                ),
                Text(
                  "Giới tính: ${user["gender"]}",
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
