import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MaterialApp(home: MyImageSlider(),
    debugShowCheckedModeBanner: false,)
  );
}

class MyImageSlider extends StatefulWidget {
  const MyImageSlider({super.key});

  @override
  State<MyImageSlider> createState() => _MyImageSliderState();
}

class _MyImageSliderState extends State<MyImageSlider> {
  final List<Map<String, dynamic>> imgList = [

    {"type": "asset", "path": "Images/quotes.jpg"},
    {"type": "asset", "path": "Images/quotes0.jpg"},
    {"type": "asset", "path": "Images/quotes3.jpg"},
    {"type": "asset", "path": "Images/quotes4.jpg"},
    {"type": "asset", "path": "Images/quotes5.jpg"},
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Image Carousel", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)), centerTitle: true),
      body: Column(
        children: [
          SizedBox(height: 20),

          CarouselSlider(
            options: CarouselOptions(
              height: 300.0,
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.decelerate,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              viewportFraction: 0.8,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            items: imgList.map((item) => Container(
              margin: const EdgeInsets.all(5.0),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                child: item["type"] == "asset"
                    ? Image.asset(
                  item["path"],
                  fit: BoxFit.cover,
                  width: 1000,
                )

                    : Image.network(
                  item["path"],
                  fit: BoxFit.cover,
                  width: 1000,
                ),
              ),
            )).toList(),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imgList.asMap().entries.map((entry) {
              return Container(
                width: 15.0,
                height: 15.0,
                margin: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.deepPurpleAccent.withOpacity(
                      _currentIndex == entry.key ? 0.4 : 0.9
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}