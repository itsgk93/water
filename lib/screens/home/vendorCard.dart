import 'package:flutter/material.dart';

class VendorCard extends StatelessWidget {
  final vendorname;
  final url;
  final deliveryTime;
  final ratingTotal;
  final reviewCount;

  VendorCard(this.vendorname, this.url, this.deliveryTime, this.ratingTotal,
      this.reviewCount);

  @override
  Widget build(BuildContext context) {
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
                        height: 80,
                        margin: EdgeInsets.all(10),
                        child: Image.network(
                          url,
                          height: 80,
                          width: 80,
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
                              vendorname,
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                  fontFamily: ''),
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
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                ' ${double.parse((ratingTotal / reviewCount).toStringAsFixed(1))}',
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '  ($reviewCount Reviews)',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              // Text(
                              //   '₹ 50           ',
                              //   style: TextStyle(
                              //     fontSize: 15,
                              //     color: Colors.black,
                              //   ),
                              // ),
                              Icon(
                                Icons.fiber_manual_record,
                                size: 15,
                                color: Colors.indigo.shade700,
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                ' $deliveryTime min',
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
