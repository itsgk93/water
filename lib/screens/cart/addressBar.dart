import 'package:flutter/material.dart';
import 'package:water/screens/address/address.dart';
import 'package:water/utilities/data.dart';

class AddressBar extends StatefulWidget {
  @override
  _AddressBarState createState() => _AddressBarState();
}

class _AddressBarState extends State<AddressBar> {
  @override
  Widget build(BuildContext context) {
    String address = addressList[defaultAddressId - 1]['address1'] +
        addressList[defaultAddressId - 1]['address2'];
    String area = addressList[defaultAddressId - 1]['area'];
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
                    margin: EdgeInsets.fromLTRB(15, 10, 0, 5),
                    alignment: Alignment.centerLeft,
                    child: Text('DELIVERY AT',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600))),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text('$address',
                              style: TextStyle(color: Colors.white)),
                          Text('$area', style: TextStyle(color: Colors.white)),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Address(
                            fromMenu: false,
                          )),
                );
              },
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
