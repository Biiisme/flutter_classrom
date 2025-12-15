import 'package:flutter_application_1/B13/Login_api.dart';
import 'package:flutter_application_1/B13/profile.dart';
import 'package:flutter/material.dart';

class B13_login extends StatefulWidget {
  const B13_login({super.key});

  @override
  State<B13_login> createState() => _B13_loginState();
}

class _B13_loginState extends State<B13_login> {
  String username = '';
  String passWord = '';
  bool _eye = true;

  String? userError;
  String? passError;

  void login() async {
    setState(() {
      userError = username.isEmpty ? 'Vui lòng nhập tên người dùng' : null;
      passError = passWord.isEmpty ? 'Vui lòng nhập mật khẩu' : null;
    });

    if (userError == null && passError == null) {
      int? userId = await loginApi.login(username, passWord);

      if (userId != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => profile(userId: userId)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Sai username hoặc mật khẩu"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Form Đăng nhập',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Tên người dùng',
                  errorText: userError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.person),
                ),
                onChanged: (value) {
                  setState(() {
                    username = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: _eye, // tiện ích có sẳn của flutter
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  errorText: passError, // gọi passError để hiện thị cảnh báo
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _eye ? Icons.remove_red_eye : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _eye = !_eye;
                      });
                    },
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    passWord = value;
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: login,
                icon: Icon(Icons.login, color: Colors.white),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                label: Text(
                  'Đăng nhập',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
