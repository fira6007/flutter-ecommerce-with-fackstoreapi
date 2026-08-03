import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  final List<Map> _prods = [];

  final List<int> _cartItems = [];

  @override
  void initState() {
    super.initState();
    Uri uri = Uri.parse("https://fakestoreapi.com/products");
    get(uri).then((res) {
      final data = jsonDecode(res.body) as List;
      setState(() {
        _prods.addAll(data.map((e) => e as Map));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: appBar(),
      body: Column(
        children: [
          Text("search bar"),
          if (_prods.isEmpty) ...[
            Spacer(),
            SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.orange.shade500,
              ),
            ),
            Spacer(),
          ] else
            carouselSlider(),
        ],
      ),
    );
  }

  CarouselSlider carouselSlider() {
    return CarouselSlider(
      items: _prods.map((e) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10.0,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade50,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, color: Colors.yellow, size: 15),
                          SizedBox(width: 5),
                          Text(
                            "${e['rating']['rate']} out of 5",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Image.network(e["image"], height: 200),
                  Spacer(),
                  Text(
                    e["title"],
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    e["description"],
                    maxLines: 3,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "\$${e["price"]}",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            int id = e['id'];
                            if (_cartItems.contains(id)) {
                              _cartItems.remove(id);
                            } else {
                              _cartItems.add(id);
                            }
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.orange.shade50,
                          ),
                          child: Icon(
                            _cartItems.contains(e['id'])
                                ? Icons.remove_shopping_cart_rounded
                                : Icons.shopping_cart_rounded,
                            size: 20,
                            color: Colors.orange,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 480,
        enlargeCenterPage: true,
        enlargeFactor: 0.2,
        autoPlay: true,
        autoPlayAnimationDuration: Duration(seconds: 2),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      backgroundColor: Colors.orange[50],
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xffc8b893)),
      title: Center(
        child: Text(
          "Lemonade Store",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xffc8b893),
          ),
        ),
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.shopping_cart_rounded),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                padding: EdgeInsets.all(4.5),
                child: Text(
                  "${_cartItems.length}",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xffc8b893),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
