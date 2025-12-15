import 'dart:async';

import 'package:flutter/material.dart';

class CountDown extends StatefulWidget {
  const CountDown({super.key});

  @override
  State<CountDown> createState() => _CountDownState();
}

class _CountDownState extends State<CountDown> {
  int second = 0;
  final TextEditingController textController = TextEditingController();
  int initialSecondValue = 0;
  Timer? time;

  String setSecond() {
    if (second <= 0) {
      return "00:00";
    }
    int minutes = second ~/ 60;
    int secondFull = second % 60;

    String minToStr = minutes.toString().padLeft(2, '0');
    String secondToStr = secondFull.toString().padLeft(2, '0'); 
    
    return "$minToStr:$secondToStr";
  }

  void getSecondToTextFiled() {
    int? text = int.tryParse(textController.text);
    if (text != null && text >= 0) {
      stopTimer();
      setState(() {
        initialSecondValue = text;
        second = text;
      });
      textController.clear();
      if (second > 0) {
        startCountDown(); 
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập một số nguyên dương hợp lệ!')),
      );
    }
  }
  

  void reset() {
    stopTimer(); 
    setState(() {
      second = 0;
      initialSecondValue = 0; 
    });
  }

  @override
  void dispose() {
    stopTimer(); 
    textController.dispose();
    super.dispose();
  }

 
  void startCountDown() {

    if (time != null && time!.isActive || second <= 0) {
      return;
    }
    

    time = Timer.periodic(Duration(seconds: 1), (timer) { 
      setState(() {
        if (second > 0) {
          second--;
        } else {
          stopTimer();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Đếm ngược đã kết thúc!')),
          );
        }
      });
    });
  }

  void stopTimer() {
    if (time != null) {
      time!.cancel();
      time = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  @override
  Widget myBody() {
    return Column(
      children: [Header(), Expanded(child: Main())],
    );
  }

  Widget Header() {
    return Container(
      width: double.infinity,
      height: 43,
      color: Colors.blueAccent,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Bộ đếm thời gian",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          )
        ],
      ),
    );
  }

  Widget Main() {
    Color counterColor = time != null && time!.isActive ? Colors.red : Colors.green;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Nhập số giây cần đếm: ",
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 7,),
          SizedBox(
            width: 400,
            child: TextField(
              controller: textController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Nhập ở đây...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10,),
          Text(
            setSecond(),
            style: TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.bold,
                color: counterColor), 
          ),
          const SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: getSecondToTextFiled, 
                child: const Text("Bắt đầu"), 
              ),
              const SizedBox(width: 10,),
              ElevatedButton(
                onPressed: reset,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber, foregroundColor: Colors.black),
                child: const Text("Đặt lại"),
              ) 
            ],
          )
        ],
      ),
    );
  }
}