import 'package:flutter/material.dart';
import 'package:water/core/navMenu.dart';

class ComingSoon extends StatelessWidget {
  final bool isBottomNeeded;
  final String widgetName;
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  ComingSoon(this.widgetName, {this.isBottomNeeded: true});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,
        endDrawer: NavigationPanel(),
        appBar: isBottomNeeded
            ? AppBar(
                backgroundColor: Colors.white,
                automaticallyImplyLeading: true,
                leading: IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                  ),
                  splashColor: Colors.black,
                  onPressed: widgetName == 'Search'
                      ? () => Navigator.pushReplacementNamed(context, 'home')
                      : () => Navigator.pop(context, false),
                ),
              )
            : null,
        body: Center(
            child: Column(children: <Widget>[
          Center(
            child: Image.asset(
              'assets/images/comingsoon.png',
              height: MediaQuery.of(context).size.height * 0.45,
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).orientation == Orientation.landscape
                ? 15
                : 60,
          ),
          Text(
            'Coming Soon',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
              fontFamily: 'SF_UI',
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).orientation == Orientation.landscape
                ? 15
                : 30,
          ),
          Text(
            widgetName ?? 'Enrich Widget',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.normal,
              fontFamily: 'SF_UI',
            ),
          ),
        ])));
  }
}
