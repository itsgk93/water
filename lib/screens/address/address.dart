import 'package:flutter/material.dart';
import 'package:water/screens/address/addAddress.dart';
import 'package:water/screens/address/addressField.dart';
import 'package:water/utilities/data.dart';

class Address extends StatefulWidget {
  final bool fromMenu;
  Address({this.fromMenu = true});
  @override
  _AddressState createState() => _AddressState();
}

class _AddressState extends State<Address> {
  int radioValue = defaultAddressId;
  showPopupMenu(Offset offset, num addressId) async {
    double left = offset.dx;
    double top = offset.dy;
    await showMenu(
      context: context,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.0),
      ),
      position: RelativeRect.fromLTRB(left, top + 5, 0, 0),
      items: [
        PopupMenuItem<String>(
            height: 20,
            child: Container(
              width: 80,
              child: FlatButton(
                onPressed: () {
                  Navigator.pop(context);
                  addAddressBottomSheet(context, addressId);
                },
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: EdgeInsets.all(0),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.edit,
                      color: Colors.blue.shade900,
                      size: 20,
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    Text(
                      'Edit',
                      style: TextStyle(fontSize: 15),
                    )
                  ],
                ),
              ),
            ),
            value: 'Edit'),
        PopupMenuItem<String>(
            height: 20,
            child: Container(
              width: 80,
              child: FlatButton(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onPressed: () {
                  addressList
                      .removeWhere((element) => element['id'] == addressId);
                  Navigator.pop(context);
                  setState(() {});
                },
                padding: EdgeInsets.all(0),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.delete,
                      color: Colors.deepOrange.shade900,
                      size: 20,
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    Text(
                      'Delete',
                      style: TextStyle(fontSize: 15),
                    )
                  ],
                ),
              ),
            ),
            value: 'Delete'),
      ],
      elevation: 8.0,
    );
  }

  addressChangeHandler(val) {
    setState(() {
      radioValue = val;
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
              Navigator.of(context).pop();
            },
          ),
          title: Container(
            alignment: Alignment.centerLeft,
            child: Text(
              'Address',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
      ),
      body: Stack(
        children: <Widget>[
          Container(
            // color: Colors.white,
            child: Column(
              children: <Widget>[
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(20),
                  child: RaisedButton(
                    onPressed: () {
                      addAddressBottomSheet(context, null);
                    },
                    padding: EdgeInsets.fromLTRB(50, 10, 50, 10),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side:
                            BorderSide(color: Colors.blue.shade800, width: 2)),
                    child: Text(
                      'Add New Address',
                      style: TextStyle(
                          fontSize: 16,
                          // fontFamily: 'Carnas',
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                Container(height: 20, color: Colors.black12),
                Container(
                  padding: EdgeInsets.fromLTRB(15, 15, 15, 5),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ADDRESS',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Divider(
                  color: Colors.black,
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.only(bottom: 200),
                    shrinkWrap: false,
                    primary: false,
                    scrollDirection: Axis.vertical,
                    children: addressList != null
                        ? addressList
                            .map<Widget>((x) {
                              return AddressField(x, showPopupMenu, radioValue,
                                  addressChangeHandler);
                            })
                            .where((child) => child != null)
                            .toList()
                        : null,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            height: 100,
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.all(20),
              child: RaisedButton(
                  onPressed: () {
                    defaultAddressId = radioValue;
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    widget.fromMenu
                        ? 'MAKE DEFAULT ADDRESS'
                        : 'CONFIRM ADDRESS',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 22),
                  ),
                  color: Colors.white,
                  shape: StadiumBorder()),
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.blue.shade900, Colors.blue.shade500])),
            ),
          )
        ],
      ),
    );
  }
}
