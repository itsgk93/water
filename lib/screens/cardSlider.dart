import 'package:flutter/material.dart';

class CardSlider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.symmetric(vertical: 20.0),
      height: MediaQuery.of(context).size.width / 2.3,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          Container(
            height: MediaQuery.of(context).size.width / 2.5,
            width: MediaQuery.of(context).size.width - 130,
            margin: EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Card(
                // elevation: 5,
                child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                          Colors.blue.shade900,
                          Colors.blue.shade700,
                          Colors.blue.shade400
                        ])),
                    child: Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Text(
                          ' Home',
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.normal),
                        ),
                        // Text(
                        //   'Purified water ',
                        //   style: TextStyle(
                        //       fontSize: 20,
                        //       color: Colors.white,
                        //       fontWeight: FontWeight.bold),
                        // ),
                        // Text(
                        //   'Delivery in hours..',
                        //   style: TextStyle(
                        //       fontSize: 20,
                        //       color: Colors.white,
                        //       fontWeight: FontWeight.bold),
                        // ),
                      ],
                    ))),
              ),
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.width / 2.5,
            width: MediaQuery.of(context).size.width - 130,
            margin: EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Card(
                elevation: 5,
                child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                          Colors.pink.shade900,
                          Colors.pink.shade700,
                          Colors.pink.shade400
                        ])),
                    child: Center(child: Text('Home'))),
              ),
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.width / 2.5,
            width: MediaQuery.of(context).size.width - 130,
            margin: EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Card(
                elevation: 5,
                child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                          Colors.deepOrange.shade900,
                          Colors.deepOrange.shade700,
                          Colors.deepOrange.shade400
                        ])),
                    child: Center(child: Text('Home'))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
