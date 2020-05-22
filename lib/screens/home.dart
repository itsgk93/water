import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:water/screens/cardSlider.dart';
import 'package:water/screens/navMenu.dart';
import 'package:water/screens/vendorCard.dart';

class Home extends StatelessWidget {
  final FirebaseUser user;
  Home({this.user});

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
          title: Container(
            alignment: Alignment.centerLeft,
            child: Text(
              'Sector 46, Gurgaon',
              style: TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(
                Icons.notifications,
                color: Colors.grey.shade800,
              ),
              splashColor: Colors.black,
              onPressed: () {
                Navigator.of(context).pushNamed('login');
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
            // Card(
            //   margin: EdgeInsets.all(0),
            //   // elevation: 5,
            //   child:
            CardSlider(),
            // ),
            Container(
              // color: Colors.white,s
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
                  // color: Colors.indigo.shade100,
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
