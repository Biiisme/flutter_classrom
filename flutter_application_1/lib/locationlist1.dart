import 'package:flutter/material.dart';

class locationlist1 extends StatelessWidget {
  const locationlist1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              backGroundHeader(),
              menuHeader(),
              countLocation(),
              Content1(),
              Content2(),
              Content3(),
              Content4(),
            ],
          ),
        ),
        Positioned(
          top: 50,
          left: 0,
          right: 0,
          child: Center(child: titleLocation()),
        ),
      ],
    );
  }

  Widget backGroundHeader() {
    return Container(
      width: double.infinity,
      height: 80,
      color: const Color(0xFF003B95),
    );
  }

Widget titleLocation() {
  return Container(
    height: 55,
    margin: const EdgeInsets.symmetric(horizontal: 12),
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.orange, width: 3),
    ),
    child: Row(
      children: [
        const Icon(Icons.chevron_left, size: 25),

        const SizedBox(width: 8),

        /// TEXT GIỮA – CO GIÃN
        Expanded(
          child: Text(
            "Xung quanh vị trí hiện tại",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),

        const SizedBox(width: 8),

        /// NGÀY
        Text(
          "23–24 thg 10",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}

  Widget menuHeader() {
    return Container(
      height: 70,
      width: double.infinity,
      padding: const EdgeInsets.only(top: 20, right: 35, left: 35),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Row(
            children: [
              Icon(Icons.align_horizontal_center),
              SizedBox(width: 5),
              Text("Sắp xếp"),
            ],
          ),
          Row(
            children: [
              Icon(Icons.filter_alt_outlined),
              SizedBox(width: 5),
              Text("Bộ lọc"),
            ],
          ),
          Row(
            children: [
              Icon(Icons.map_outlined),
              SizedBox(width: 5),
              Text("Bản đồ"),
            ],
          ),
        ],
      ),
    );
  }

  Widget countLocation() {
    return Container(
      margin: EdgeInsets.only(top: 20, left: 20),
      child: Row(children: [Text("757 chỗ nghỉ")]),
    );
  }

  Widget Content1() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 206, 203, 203),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/bt1.png",
                  width: 170,
                  height: 190,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Bao bữa sáng",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "aNhill Boutique",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border, color: Colors.grey),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(Icons.star, color: Colors.amber, size: 18),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Color(0xFF003B95),
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text("9,5", style: TextStyle(color: Colors.white)),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Xuất sắc",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("95 đánh giá"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.black,
                    ),
                    SizedBox(width: 4),
                    Text("Huế"),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("Cách bạn 0,6km"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text(
                          "1 suite riêng tư:",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(" 1 giường"),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "US\$109",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Đã bao gồm thuế và phí",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget Content2() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 206, 203, 203),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/bt2.png",
                  width: 170,
                  height: 190,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Bao bữa sáng",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "An Nam Hue Boutique",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border, color: Colors.grey),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Color(0xFF003B95),
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text("9,2", style: TextStyle(color: Colors.white)),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Tuyệt hào",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("34 đánh giá"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.black,
                    ),
                    SizedBox(width: 4),
                    Text("Cư Chinh"),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("Cách bạn 0,9km"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text(
                          "1 phòng khách sạn:",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(" 1 giường"),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "US\$20",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Đã bao gồm thuế và phí",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget Content3() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 206, 203, 203),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/bt3.png",
                  width: 170,
                  height: 270,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Huế Jade Hill Villa",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border, color: Colors.grey),
                  ],
                ),
                SizedBox(height: 4),
                Row(children: [Text("Được quản lý bởi một host cá nhân")]),
                SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Color(0xFF003B95),
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text("8,0", style: TextStyle(color: Colors.white)),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Rất tốt",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("1 đánh giá"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.black,
                    ),
                    SizedBox(width: 4),
                    Text("Cư Chinh"),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("Cách bạn 1,3km"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text(
                          "1 biệt thự nguyên căn - 1.000m²",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 5,
                    children: [
                      Text("4 giường"),

                      Transform.translate(
                        offset: Offset(0, 8),
                        child: Icon(Icons.circle, size: 4, color: Colors.black),
                      ),
                      Text("3 phòng ngủ"),
                      Transform.translate(
                        offset: Offset(0, 8),
                        child: Icon(Icons.circle, size: 4, color: Colors.black),
                      ),
                      Text("1 phòng khách"),
                      Transform.translate(
                        offset: Offset(0, 8),
                        child: Icon(Icons.circle, size: 4, color: Colors.black),
                      ),
                      Text("3 phòng tắm"),
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "US\$285",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Đã bao gồm thuế và phí",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Chỉ còn 1 căn với giá này trên Booking.com",
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.check, size: 15),
                    SizedBox(width: 5),
                    Text(
                      "Không cần thanh toán trước",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget Content4() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 206, 203, 203),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/bt4.png",
                  width: 170,
                  height: 190,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Bao bữa sáng",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "aNhill Boutique",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border, color: Colors.grey),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(Icons.star, color: Colors.amber, size: 18),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Color(0xFF003B95),
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text("9,5", style: TextStyle(color: Colors.white)),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Xuất sắc",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("95 đánh giá"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.black,
                    ),
                    SizedBox(width: 4),
                    Text("Huế"),
                    SizedBox(width: 5),
                    Icon(Icons.circle, size: 4, color: Colors.black),
                    SizedBox(width: 5),
                    Text("Cách bạn 0,6km"),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text(
                          "1 suite riêng tư:",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(" 1 giường"),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "US\$109",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Đã bao gồm thuế và phí",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
