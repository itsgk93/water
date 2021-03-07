import 'dart:convert';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:water/screens/address/area.dart';
import 'package:water/screens/home/cardSlider.dart';
import 'package:water/core/navMenu.dart';
import 'package:water/screens/home/store/store.dart';
import 'package:water/screens/home/vendorCard.dart';

class Home extends StatefulWidget {
  final FirebaseUser user;
  Home({this.user});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  final db = Firestore.instance;
  final store = HomeStore();

  @override
  void initState() {
    super.initState();
    // getData();
    store.getVendorDetails();
  }

  areaChange(val) {
    store.updateArea(val);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: NavigationPanel(),
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 60), // 44 is the height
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
              child: AreaModule(
                areaChange: areaChange,
              )),
          actions: <Widget>[
            IconButton(
              icon: Icon(
                Icons.notifications,
                color: Colors.grey.shade800,
              ),
              splashColor: Colors.black,
              onPressed: () {
                // modalBottomSheetMenu(context, widget.user);
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white.withOpacity(.95),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 20),
        child: Observer(builder: (context) {
          return store.hasException == true
              ? Container(
                  child: Text('Exception'),
                )
              : Column(
                  children: <Widget>[
                    CardSlider(),
                    store.vendorData != null
                        ? Container(
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.fromLTRB(15, 15, 10, 5),
                            child: Text(
                              '${store.vendorData.length} delivery places around you',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        : Text(''),
                    ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.fromLTRB(5, 10, 5, 5),
                          height: MediaQuery.of(context).size.height * .63,
                          child: ListView(
                            physics: AlwaysScrollableScrollPhysics(),
                            shrinkWrap: false,
                            primary: false,
                            scrollDirection: Axis.vertical,
                            children: store.vendorData != null
                                ? store.vendorData
                                    .map<Widget>((v) {
                                      return VendorCard(
                                          v.vendorname,
                                          v.image,
                                          v.deliveryTime,
                                          v.ratingTotal,
                                          v.reviewCount);
                                    })
                                    .where((child) => child != null)
                                    .toList()
                                : [CircularProgressIndicator()],
                          ),
                        ))
                  ],
                );
        }),
      ),
    );
  }
}
