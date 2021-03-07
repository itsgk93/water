import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

orderModalBottomSheetMenu(context) async {
  //
  await showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      isDismissible: false,
      context: context,
      builder: (builder) {
        return Order();
      });
}

class Order extends StatefulWidget {
  @override
  _OrderState createState() => _OrderState();
}

class _OrderState extends State<Order> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          color: Colors.blue.shade400,
          child: Column(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 150),
                child: Column(
                  children: <Widget>[
                    Text(
                      'ORDER',
                      style: TextStyle(fontSize: 30, color: Colors.black),
                    ),
                    Text(
                      'CONFIRMED',
                      style: TextStyle(fontSize: 30, color: Colors.black),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 100,
                      child: Container(
                          child: SvgPicture.asset(
                        'assets/images/gallon1.svg',
                      )),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Thank you for the order.',
                      style: TextStyle(fontSize: 25, color: Colors.black),
                    ),
                    Text(
                      'It will be delivered soon !!',
                      style: TextStyle(fontSize: 25, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
          height: MediaQuery.of(context).size.height * .8,
        ),
        Positioned(
          bottom: 0,
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, 'home');
            },
            child: Container(
                height: 100,
                width: MediaQuery.of(context).size.width,
                color: Colors.white,
                child: Center(
                    child: Text(
                  'DONE',
                  style: TextStyle(
                      fontSize: 30, color: Colors.black, fontFamily: 'Carnas'),
                ))),
          ),
        )
      ],
    );
  }
}
