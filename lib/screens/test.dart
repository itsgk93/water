import 'package:flutter/material.dart';
import 'package:water/screens/cart/cartItems.dart';
import 'package:water/utilities/data.dart';

class Test extends StatefulWidget {
  @override
  _TestState createState() => _TestState();
}

class _TestState extends State<Test> {
  num totalAmount = 0;
  num totalItems = 0;

  @override
  void initState() {
    super.initState();
    updateCartAtInit('add');
  }

  updateCart(method, price) {
    if (cartList.length == 0) {
      setState(() {
        totalAmount = 0;
        totalItems = 0;
      });
      Navigator.pop(context);
    } else {
      setState(() {
        totalAmount =
            method == 'add' ? totalAmount + price : totalAmount - price;
        totalItems = method == 'add' ? totalItems + 1 : totalItems - 1;
      });
    }
  }

  updateCartAtInit(method) {
    cartList.forEach((i) {
      setState(() {
        totalAmount = method == 'add'
            ? totalAmount + (i['price'] * i['quantity'])
            : totalAmount - (i['price'] * i['quantity']);
        totalItems = method == 'add' ? totalItems + 1 : totalItems - 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      margin: EdgeInsets.only(top: 280),
      height: MediaQuery.of(context).size.height / 1.5,
      // color: Colors.transparent,
      child: Stack(
        children: <Widget>[
          SingleChildScrollView(
            child: Column(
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
                          child: Text(
                            'CHANGE',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(top: 20),

                  color: Colors.black12.withOpacity(.06),
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  // padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: cartList != null
                        ? cartList
                            .map<Widget>((item) {
                              // final title =
                              //     catData.title.toLowerCase().replaceAll(" ", "-");
                              return CartItems(
                                item['itemName'],
                                item['price'],
                                // addItems,
                                item['quantity'],
                              );
                            })
                            .where((child) => child != null)
                            .toList()
                        : null,
                  ),
                )
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            height: 100,
            width: MediaQuery.of(context).size.width,
            child: Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.amber.shade800, Colors.amber])),
              // height: 50,
              padding: EdgeInsets.all(20),
              // color: Colors.white,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '₹ $totalAmount',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'TOTAL',
                          style: TextStyle(color: Colors.black, fontSize: 14),
                        ),
                      ],
                    ),
                    RaisedButton(
                      padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
                      onPressed: () {},
                      child: Container(
                        height: 30,
                        child: Center(
                          child: Text(
                            'PLACE ORDER',
                            style: TextStyle(color: Colors.black, fontSize: 16),
                          ),
                        ),
                      ),

                      // color: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        // side: BorderSide(color: Colors.blue.shade800)
                      ),
                    ),
                  ]),
              // color: Colors.blue,
            ),
          ),
        ],
      ),
    ));
  }
}
