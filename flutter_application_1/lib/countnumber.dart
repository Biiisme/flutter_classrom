import 'package:flutter/material.dart';

class Countnumber extends StatefulWidget {
   Countnumber({super.key});

  @override
  State<Countnumber> createState() => _CountnumberState();
}

class _CountnumberState extends State<Countnumber> {
  int curNumber = 1;

  void Nextbtn(){
    setState(() {
      curNumber++;
    });
  }

  void Backbtn(){
    setState(() {
      if(curNumber >=1){
        curNumber--;
      }
    });
  }

  void resetbtn(){
    setState(() {
      curNumber = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    return Column(children: [Header(), Expanded(child: Main())]);
  }

  Widget Header() {
    return Container(
      width: double.infinity,
      height: 40,
      color: Colors.amber,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Ứng dụng đếm số",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        ],
      ),
    );
  }

  Widget Main() {
    return Center(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
         Text("Giá trị hiện tại"),
         SizedBox(height: 10),
        Text(
          "$curNumber",
          style:  TextStyle(
              fontWeight: FontWeight.bold, fontSize: 25, color: Colors.red),
        ),
         SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed: Backbtn,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber, foregroundColor: Colors.black),
                child:  Text("Giảm")),
             SizedBox(width: 10),
            ElevatedButton(onPressed: resetbtn, child:  Text("Đặt lại")),
             SizedBox(width: 10),
            ElevatedButton(
                onPressed: Nextbtn,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, foregroundColor: Colors.black),
                child:  Text("Tăng")),
          ],
        )
      ],
    ));
  }
}