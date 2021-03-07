import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:water/screens/products/itemsCard.dart';
import 'package:water/screens/cart/modalSheet.dart';
import 'package:water/utilities/data.dart';

class Products extends StatefulWidget {
  @override
  _ProductsState createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  num totalAmount = 0;
  num totalItems = 0;

  void addAmount(val) {
    setState(() {
      totalAmount = totalAmount + val;
    });
  }

  void addItems(val) {
    setState(() {
      totalItems = totalItems + val;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 40), // 44 is the height
        child: AppBar(
          brightness: Brightness.light,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
            splashColor: Colors.black,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          // actions: <Widget>[
          //   IconButton(
          //     icon: Icon(
          //       Icons.search,
          //       color: Colors.grey.shade800,
          //     ),
          //     splashColor: Colors.black,
          //     onPressed: () {
          //       // Navigator.of(context).pushNamed('/');
          //     },
          //   ),
          // ],
        ),
      ),
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            // padding: EdgeInsets.only(bottom: 20),
            child: Column(
              children: <Widget>[
                Container(
                  color: Colors.white,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.fromLTRB(10, 10, 10, 0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Sodhi Supermart',
                          style: TextStyle(
                              fontSize: 22,
                              // fontFamily: 'Carnas',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Divider(
                        color: Colors.black45,
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Column(children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: Colors.grey.shade700,
                                  ),
                                  Text(
                                    ' 4.0',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                '  (10 Reviews)',
                                style: TextStyle(fontSize: 14),
                              ),
                            ]),
                            Column(children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Text(
                                    '30 min',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                'Delivery Time',
                                style: TextStyle(fontSize: 14),
                              ),
                            ]),
                            Column(children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Text(
                                    '₹ 50',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                'Per Bottle',
                                style: TextStyle(fontSize: 14),
                              ),
                            ])
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  color: Colors.black12,
                  height: 20,
                ),
                Container(
                  color: Colors.black12,
                  margin: EdgeInsets.only(bottom: 20),
                  height: MediaQuery.of(context).size.height * .8,
                  child: ListView(
                    physics: AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.only(bottom: 200),
                    shrinkWrap: false,
                    primary: false,
                    scrollDirection: Axis.vertical,
                    children: products != null
                        ? products
                            .map<Widget>((item) {
                              // final title =
                              //     catData.title.toLowerCase().replaceAll(" ", "-");
                              return ItemCard(
                                  item['itemName'],
                                  item['price'],
                                  item['url'],
                                  addAmount,
                                  addItems,
                                  item['quantity']);
                            })
                            .where((child) => child != null)
                            .toList()
                        : null,
                  ),
                ),
                // Container(
                //   color: Colors.white,
                // )
              ],
            ),
          ),
          totalItems != 0
              ? Positioned(
                  bottom: 0,
                  height: 100,
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                    padding: EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '$totalItems Items  |  ₹ $totalAmount  ',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                        RaisedButton(
                          onPressed: () {
                            modalBottomSheetMenu(context);
                            // Navigator.pushNamed(context, 'cart');
                          },
                          color: Colors.white,
                          shape: StadiumBorder(),
                          child: Container(
                              height: 45,
                              child: Center(
                                  child: Text(
                                'View Cart',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ))),
                        ),
                      ],
                    ),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                          Colors.blue.shade900,
                          Colors.blue.shade500
                        ])), // color: Colors.deepOrange.shade500,
                  ),
                )
              : Container()
        ],
      ),
    );
  }
}
