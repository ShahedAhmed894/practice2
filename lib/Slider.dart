import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
class Slider_page extends StatefulWidget {
  const Slider_page({super.key});

  @override
  State<Slider_page> createState() => _Slider_pageState();
}

class _Slider_pageState extends State<Slider_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("slider",style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFF143174),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          CarouselSlider(
              items: [
                Container(
                  height: 200,
                  width: 300,
                  child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHiH7tbraYIpzFKwMXX8lcZYPMijze2qMtZg&s",fit: BoxFit.fill,),
                ),
                Container(
                  height: 200,
                  width: 300,
                  child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsHAMcHh3rd5VgmxOu43H4GMLz-MAp--fT6g&s",fit: BoxFit.fill,),
                ),
                Container(
                  height: 200,
                  width: 300,
                  child: Image.network("https://www.tinytown.in/cdn/shop/articles/toy_cars.jpg?v=1690562000",fit: BoxFit.fill,),
                ),
                Container(
                  height: 200,
                  width: 300,
                  child: Image.network("https://images.othoba.com/images/thumbs/0494457_car-toy-for-kids_400.jpeg",fit: BoxFit.fill,),
                ),
              ], 
              options: CarouselOptions(
                aspectRatio: 16/9,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                viewportFraction: 0.8,
              )
          )
        ],
      ),
    );
  }
}
