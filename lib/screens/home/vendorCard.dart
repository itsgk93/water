import 'package:flutter/material.dart';

class VendorCard extends StatelessWidget {
  final number;
  VendorCard(this.number);

  @override
  Widget build(BuildContext context) {
    String imgUrl = number == 1
        ? 'assets/images/vendor.png'
        : (number % 2 == 0
            ? 'assets/images/vendor2.png'
            : 'assets/images/vendor1.png');
    // imgUrl = '';
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, 'products');
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            color: Colors.white,
            child: Column(children: <Widget>[
              Container(
                child: Row(
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 80,
                        margin: EdgeInsets.all(10),
                        child: Image.asset(
                          imgUrl,
                          height: 80,
                        ),
                      ),
                    ),
                    //
                    Container(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            child: Text(
                              'Vendor $number',
                              style: TextStyle(
                                  fontSize: 20,
                                  // fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontFamily: 'Carnas'),
                            ),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          Row(
                            children: <Widget>[
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.grey.shade700,
                              ),
                              Text(
                                ' 4.0',
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '  (10 Reviews)',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                '₹ 50 per bottle    ',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black,
                                ),
                              ),
                              Icon(
                                Icons.fiber_manual_record,
                                size: 10,
                                color: Colors.indigo.shade700,
                              ),
                              Text(
                                ' 30 min',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
