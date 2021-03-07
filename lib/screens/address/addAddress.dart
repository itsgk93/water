import 'package:flutter/material.dart';
import 'package:water/screens/address/area.dart';
import 'package:water/utilities/data.dart';

addAddressBottomSheet(context, id) {
  showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      context: context,
      builder: (builder) {
        return AddAddress(id);
      });
}

class AddAddress extends StatefulWidget {
  final id;
  AddAddress(this.id);
  @override
  _AddAddressState createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  TextEditingController _controller1 = new TextEditingController();
  TextEditingController _controller2 = new TextEditingController();

  String address1 = '';
  String address2 = '';
  String area = addressList[0]['area'];

  @override
  void initState() {
    super.initState();
    checkAddress();
    area = widget.id != null
        ? addressList[widget.id - 1]['area']
        : addressList[0]['area'];
  }

  areaChange(val) {
    setState(() {
      area = val;
    });
  }

  checkAddress() {
    _controller1.text =
        widget.id != null ? addressList[widget.id - 1]['address1'] : '';
    _controller2.text =
        widget.id != null ? addressList[widget.id - 1]['address2'] : '';
    setState(() {
      address1 = _controller1.text;
      address2 = _controller2.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    _controller1.addListener(() {
      setState(() {
        address1 = _controller1.text;
      });
    });
    _controller2.addListener(() {
      setState(() {
        address2 = _controller2.text;
      });
    });
    return Stack(
      children: <Widget>[
        Container(
            height: MediaQuery.of(context).size.height * .75,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'ADD NEW ADDRESS',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 20,
                    color: Colors.black12,
                  ),
                  Container(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Address Line 1',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            )),
                        Row(
                          children: <Widget>[
                            Expanded(
                                child: TextField(
                              controller: _controller1,
                              keyboardType: TextInputType.text,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: "House/Flat No'...",
                                hintStyle: TextStyle(color: Colors.black26),
                              ),
                              style: TextStyle(
                                  color: Colors.black, fontSize: 16.0),
                            )),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Address Line 2',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            )),
                        Row(
                          children: <Widget>[
                            Expanded(
                                child: TextField(
                              controller: _controller2,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: "Society/Landmark...",
                                hintStyle: TextStyle(color: Colors.black26),
                              ),
                              style: TextStyle(
                                  color: Colors.black, fontSize: 16.0),
                            )),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Area/Locality',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            )),
                        AreaModule(areaChange: areaChange, defaultArea: area),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'City',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            )),
                        Row(
                          children: <Widget>[
                            Expanded(
                                child: TextField(
                              autofocus: true,
                              decoration: InputDecoration(
                                hintStyle: TextStyle(color: Colors.black26),
                              ),
                              enabled: false,
                              controller: TextEditingController(
                                text: 'Gurgaon',
                              ),
                              style: TextStyle(
                                  color: Colors.black, fontSize: 16.0),
                            )),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ])),
        address1 != ''
            ? Positioned(
                bottom: 0,
                height: 100,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: RaisedButton(
                    padding: EdgeInsets.fromLTRB(40, 10, 40, 10),
                    onPressed: () {
                      if (widget.id == null) {
                        addressList.add({
                          "id": addressList.length + 1,
                          'address1': address1,
                          'address2': address2,
                          'area': area
                        });
                      } else {
                        addressList[widget.id - 1]['address1'] = address1;
                        addressList[widget.id - 1]['address2'] = address2;
                        addressList[widget.id - 1]['area'] = area;
                      }
                      Navigator.pushReplacementNamed(context, 'address');
                    },
                    child: Text(
                      'Save Address',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 17),
                    ),
                    color: Colors.blue.shade800,
                    shape: StadiumBorder(),
                  ),
                ),
              )
            : Text('')
      ],
    );
  }
}
