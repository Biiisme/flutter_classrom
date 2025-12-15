import 'package:flutter/material.dart';

class LocationList2 extends StatelessWidget {
  const LocationList2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(),
            TitleSection(),
            Search(),
            Expanded(child: GridViewSection()),
          ],
        ),
      ),
    );
  }

  Widget Header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: const [
        Icon(Icons.notifications),
        SizedBox(width: 8),
        Icon(Icons.person),
      ],
    );
  }

  Widget TitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Welcome,",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        Text("Charlie", style: TextStyle(fontSize: 28)),
      ],
    );
  }

  Widget Search() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: TextField(
        cursorColor: Colors.blue,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, color: Colors.blue),
          hintText: "Search",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.blue),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }

  Widget GridViewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Saved Places",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              buildImage("assets/bt1.png"),
              buildImage("assets/bt2.png"),
              buildImage("assets/bt3.png"),
              buildImage("assets/bt4.png"),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildImage(String path) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
      ),
    );
  }
}
