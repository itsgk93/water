import 'package:flutter/material.dart';

void modalBottomSheetMenu(context) {
  showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      barrierColor: Colors.grey,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(20.0),
      // ),
      context: context,
      builder: (builder) {
        return Container(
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
                        children: <Widget>[Text('DELIVERY AT')],
                      ),
                    ),
                    Container()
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
        );
      });
}
