// stl untuk membuat statelees widget
// stf untuk membuat statefull widget

import 'package:flutter/material.dart';

class LatihanScreeen extends StatelessWidget {
  const LatihanScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var paddingTop = MediaQuery.of(context).padding.top;
    var paddingBottom = MediaQuery.of(context).padding.bottom;

    debugPrint("Height: $height");
    debugPrint("Width: $width");
    debugPrint("Padding Top: $paddingTop");
    debugPrint("Padding Bottom: $paddingBottom");

    return Scaffold(
      body: Container(
        color: Colors.green,
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.only(
            top: paddingTop,
            bottom: paddingBottom,
          ),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "lorem ipsum dolor sit amet, consectetur adipiscing elit. ",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.justify,
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text("Ini contoh button"),
              ),
              Icon(Icons.home, size: 50, color: Colors.white),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Masukkan nama anda",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.home, 
                    size: 48
                    ),
                  Icon(
                    Icons.notifications, size: 48),
                  Icon(Icons.person, size: 48),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
