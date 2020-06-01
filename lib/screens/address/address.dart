import 'package:flutter/material.dart';
import 'package:water/screens/address/addAddress.dart';
import 'package:water/utilities/data.dart';

class Address extends StatefulWidget {
  @override
  _AddressState createState() => _AddressState();
}

class _AddressState extends State<Address> {
  _showPopupMenu(Offset offset, num addressId) async {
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
      body: Column(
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
                  side: BorderSide(color: Colors.blue.shade800, width: 2)),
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
              // physics: AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 200),
              shrinkWrap: false,
              primary: false,
              scrollDirection: Axis.vertical,
              children: addressList != null
                  ? addressList
                      .map<Widget>((x) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                width: MediaQuery.of(context).size.width - 50,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(20),
                                    bottomRight: Radius.circular(20),
                                  ),
                                  child: Container(
                                    color: Colors.black12,
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      left: 15,
                                      right: 10,
                                      bottom: 10,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              x['address2'] != ''
                                                  ? x['address1'] +
                                                      ', ${x['address2']}'
                                                  : x['address1'] + '',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            Text(
                                              x['area'],
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                        GestureDetector(
                                            onTapDown:
                                                (TapDownDetails details) {
                                              _showPopupMenu(
                                                  details.globalPosition,
                                                  x['id']);
                                            },
                                            child: Icon(
                                              Icons.more_vert,
                                              color: Colors.indigo.shade900,
                                            ))
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      })
                      .where((child) => child != null)
                      .toList()
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
