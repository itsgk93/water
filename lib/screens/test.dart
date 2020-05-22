import 'package:flutter/material.dart';

class Test extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 280),
        height: MediaQuery.of(context).size.height / 1.5,
        color: Colors.transparent,
        child: Stack(
          children: <Widget>[
            Container(
              height: 70,
              width: MediaQuery.of(context).size.width,
              color: Colors.blue.shade500,
              child: Row(
                children: <Widget>[
                  Container(
                    width: MediaQuery.of(context).size.width * .8,
                    child: Column(
                      children: <Widget>[
                        Container(
                            margin: EdgeInsets.fromLTRB(15, 10, 0, 10),
                            alignment: Alignment.centerLeft,
                            child: Text('DELIVERY AT',
                                style: TextStyle(color: Colors.white))),
                        Container(
                          margin: EdgeInsets.only(left: 15),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                Icons.check_circle,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text('3189P, GF, Sector 46, Gurgaon',
                                  style: TextStyle(color: Colors.white))
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    child: GestureDetector(
                      child: Text('CHANGE'),
                    ),
                  )
                ],
              ),
            ),
            Container(
                // decoration: new BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: new BorderRadius.only(
                //         topLeft: const Radius.circular(10.0),
                //         topRight: const Radius.circular(10.0))),
                child: new Center(
              child: new Text("This is a modal sheet"),
            )),
            Positioned(
              bottom: 0,
              height: 100,
              width: MediaQuery.of(context).size.width,
              child: Container(
                decoration: BoxDecoration(border: Border.all()),
                // color: Colors.blue,
              ),
            )
          ],
        ),
      ),
    );
  }
}
