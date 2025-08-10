import 'package:flutter/material.dart';

class TarsnferScreen extends StatelessWidget {
  const TarsnferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.arrow_back, color: Colors.white),
            Text(
              "Transfer",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            Icon(Icons.question_mark, color: Colors.white),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(decoration: BoxDecoration(color: Colors.purple)),

          Positioned(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(30),
                ),
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.only(left: 50, top: 50),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 200,
                      decoration: BoxDecoration(color: Colors.grey),
                      child: Column(
                        children: [
                          Icon(Icons.people),
                          Text("trensfer to friends"),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(color: Colors.grey),
                      child: Column(
                        children: [
                          Icon(Icons.people),
                          Text("trensfer to friends"),
                        ],
                      ),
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
