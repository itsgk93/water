import 'package:flutter/material.dart';

class AddressBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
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
              child: Text(
                'CHANGE',
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }
}
