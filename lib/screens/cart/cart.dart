import 'package:flutter/material.dart';
import 'package:water/screens/cart/modalSheet.dart';
import 'package:water/utilities/data.dart';

class Cart extends StatefulWidget {
  @override
  _CartState createState() => _CartState();
}

class _CartState extends State<Cart> {
  int totalAmount = 0;
  int deliveryFee = 25;

  @override
  void initState() {
    super.initState();
    checkTotal();
  }

  checkTotal() {
    int total = 0;
    cartList.forEach((i) {
      total = total + (i['price'] * i['quantity']);
    });
    setState(() {
      totalAmount = total;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Column(
        children: <Widget>[
          Container(
            child: Center(
              child: RaisedButton(
                color: Colors.white,
                padding: EdgeInsets.all(10),
                shape: CircleBorder(),
                onPressed: () {},
                child: Icon(
                  Icons.close,
                  color: Colors.red.shade800,
                  size: 60,
                ),
              ),
            ),
            height: MediaQuery.of(context).size.height * .3,
          ),
          Container(
              color: Colors.white,
              child: CartPage(totalAmount, deliveryFee, context))
        ],
      ),
    );
  }
}
