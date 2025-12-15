import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero, // để DrawerHeader sát cạnh trên
        children: [
          // 🔹 Header của Drawer
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menu chính',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),

          // 🔹 Mục 1
          ListTile(
            title: const Text("Tiêu đề 1"),
            onTap: () {
              Navigator.pop(context); // đóng Drawer
              // Navigator.pushNamed(context, "/page1"); // nếu muốn chuyển trang
            },
          ),

          // 🔹 Mục 2
          ListTile(
            title: const Text("Tiêu đề 2"),
            onTap: () {
              Navigator.pop(context);
              // Navigator.pushNamed(context, "/page2");
            },
          ),

          // 🔹 Mục 3
          ListTile(
            title: const Text("Tiêu đề 3"),
            onTap: () {
              Navigator.pop(context);
              // Navigator.pushNamed(context, "/page3");
            },
          ),

          // 🔹 Mục 4
          ListTile(
            title: const Text("Tiêu đề 4"),
            onTap: () {
              Navigator.pop(context);
              // Navigator.pushNamed(context, "/page4");
            },
          ),
        ],
      ),
    );
  }
}
