import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:water/screens/address/area.dart';
import 'package:water/screens/home/cardSlider.dart';
import 'package:water/core/navMenu.dart';
import 'package:water/screens/home/vendorCard.dart';
import 'package:water/utilities/data.dart';

class Home extends StatefulWidget {
  final FirebaseUser user;
  Home({this.user});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: NavigationPanel(),
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 40), // 44 is the height
        child: AppBar(
          brightness: Brightness.light,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(
              Icons.menu,
              color: Colors.black,
            ),
            splashColor: Colors.black,
            onPressed: () {
              if (_scaffoldKey.currentState.isDrawerOpen) {
                Navigator.of(context).pop();
              } else {
                _scaffoldKey.currentState.openDrawer();
              }
            },
          ),
          title:
              Container(alignment: Alignment.centerLeft, child: AreaModule()),
          actions: <Widget>[
            IconButton(
              icon: Icon(
                Icons.notifications,
                color: Colors.grey.shade800,
              ),
              splashColor: Colors.black,
              onPressed: () {
                Navigator.of(context).pushNamed('address');
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white.withOpacity(.95),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 20),
        child: Column(
          children: <Widget>[
            // Container(
            //   margin: EdgeInsets.fromLTRB(10, 10, 10, 0),
            //   height: 40,
            //   decoration: BoxDecoration(
            //     border: Border.all(
            //       color: Colors.black26,
            //     ),
            //   ),
            //   child: Row(
            //     children: <Widget>[
            //       SizedBox(
            //         width: 10,
            //       ),
            //       Expanded(
            //           child: TextField(
            //         autofocus: true,
            //         decoration: InputDecoration(
            //           hintText: "Search Items...",
            //           border: InputBorder.none,
            //           hintStyle: TextStyle(color: Colors.black26),
            //         ),
            //         style: TextStyle(color: Colors.black, fontSize: 16.0),
            //       )),
            //       Icon(Icons.search),
            //     ],
            //   ),
            // ),
            CardSlider(),
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.fromLTRB(15, 15, 10, 5),
              child: Text(
                '5 delivery places around you',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ),
            ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.fromLTRB(5, 10, 5, 5),
                  height: MediaQuery.of(context).size.height * .63,
                  child: ListView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    shrinkWrap: false,
                    primary: false,
                    scrollDirection: Axis.vertical,
                    itemCount: 10,
                    itemBuilder: (context, i) {
                      return VendorCard(i + 1);
                    },
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
