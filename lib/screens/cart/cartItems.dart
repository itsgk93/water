import 'package:flutter/material.dart';
import 'package:water/utilities/data.dart';
// import 'package:water/widgets/button.dart';

class CartItems extends StatefulWidget {
  final quantity;
  final name;
  final price;
  // Function addItems;
  CartItems(this.name, this.price, this.quantity);

  @override
  _CartItemsState createState() => _CartItemsState();
}

class _CartItemsState extends State<CartItems> {
  num itemCount;
  num total;

  @override
  void initState() {
    super.initState();
    itemCount = widget.quantity;
    // total = itemCount * widget.price;
  }

  addItem() {
    setState(() {
      itemCount = itemCount + 1;
      total = itemCount * widget.price;
    });
    cartList.removeWhere((element) => element['itemName'] == widget.name);
    cartList.add({
      "itemName": '${widget.name}',
      "price": widget.price,
      "quantity": itemCount
    });
    // widget.updateCart('add', widget.price);
  }

  delItem() {
    setState(() {
      itemCount = itemCount == 0 ? itemCount : itemCount - 1;
      total = itemCount * widget.price;
    });
    cartList.removeWhere((element) => element['itemName'] == widget.name);
    itemCount != 0
        ? cartList.add({
            "itemName": '${widget.name}',
            "price": widget.price,
            "quantity": itemCount
          })
        : null;
    // widget.updateCart('sub', widget.price);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withOpacity(.6),
      child: Column(children: <Widget>[
        Container(
          child: Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(left: 13),
                child: Icon(
                  Icons.fiber_manual_record,
                  size: 15,
                  color: Colors.green.shade700,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width * .6,
                // margin: EdgeInsets.only(left: 10),
                padding: EdgeInsets.all(10),
                child: Container(
                  child: Row(
                    children: <Widget>[
                      Text(
                        '${widget.name}',
                        style: TextStyle(
                            fontSize: 16,
                            // fontWeight: FontWeight.bold,
                            fontFamily: ''
                            // fontFamily: 'Carnas'
                            ),
                      ),
                      Text(
                        '  (₹ ${widget.price})',
                        style: TextStyle(
                          fontSize: 12,
                          // fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                // ],
                // ),
              ),
              SizedBox(
                width: 40,
              ),
              Row(
                children: <Widget>[
                  Text(
                    'Qty. ',
                    style: TextStyle(
                      fontSize: 14,
                      // fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    '  ${widget.quantity}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Divider()
      ]),
    );
  }
}
