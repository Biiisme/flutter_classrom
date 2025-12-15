import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block3() {
    return (Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.call, color: Colors.orange),
                  Text("CALL", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.route, color: Colors.orange),
                  Text("ROUTE", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.share, color: Colors.orange),
                  Text("SHARE", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    ));
  }

  Widget block2() {
    var title = "Huế- Thành phố Du Lịch Di Sản";
    var subTitle = "Việt Nam";
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              Text(subTitle, style: TextStyle(color: Colors.grey)),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.orange),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var content =
        "Huế, một thành phố cổ kính nằm bên dòng sông Hương, là một trong những điểm đến du lịch nổi bật bậc nhất của Việt Nam. Với bề dày lịch sử và văn hóa, Huế không chỉ cuốn hút bởi những di sản văn hóa phong phú mà còn bởi vẻ đẹp thiên nhiên nên thơ và con người với tính cách hiền hòa, thân thiện.";
    return Padding(padding: const EdgeInsets.all(10.0), child: Text(content));
  }

  Widget block1() {
    var src =
        "https://images.pexels.com/photos/27418881/pexels-photo-27418881.jpeg";
    return Image.network(src);
  }
}
