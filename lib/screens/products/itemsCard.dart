import 'package:flutter/material.dart';
import 'package:water/utilities/data.dart';
import 'package:water/widgets/button.dart';

class ItemCard extends StatefulWidget {
  final quantity;
  final name;
  final price;
  final image;
  Function addAmount;
  Function addItems;
  ItemCard(this.name, this.price, this.image, this.addAmount, this.addItems,
      this.quantity);

  @override
  _ItemCardState createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  num itemCount;

  @override
  void initState() {
    super.initState();
    itemCount = widget.quantity;
  }

  addItem() {
    setState(() {
      itemCount = itemCount + 1;
    });
    widget.addAmount(widget.price);
    widget.addItems(1);
    cartList.removeWhere((element) => element['itemName'] == widget.name);
    cartList.add({
      "itemName": '${widget.name}',
      "price": widget.price,
      "quantity": itemCount
    });
  }

  delItem() {
    setState(() {
      itemCount = itemCount == 0 ? itemCount : itemCount - 1;
    });
    widget.addAmount(-(widget.price));
    widget.addItems(-1);
    cartList.removeWhere((element) => element['itemName'] == widget.name);
    itemCount != 0
        ? cartList.add({
            "itemName": '${widget.name}',
            "price": widget.price,
            "quantity": itemCount
          })
        : null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8, left: 10, right: 10, top: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          color: Colors.white,
          child: Column(children: <Widget>[
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      // color: Colors.blue.shade100,
                      padding: EdgeInsets.all(10),
                      child: Image.asset(
                        '${widget.image}',
                        height: 60,
                        width: 70,
                      ),
                    ),
                  ),
                  //
                  Container(
                    width: 135,
                    margin: EdgeInsets.only(left: 10),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          child: Text(
                            '${widget.name}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              // fontFamily: 'Carnas'
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                          child: Text(
                            '20 LTR',
                            style: TextStyle(
                              fontSize: 14,
                              // fontWeight: FontWeight.bold,
                              // fontFamily: 'Carnas'
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: <Widget>[
                        Text(
                          '₹ ${widget.price}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        // ],
                        // ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  AddButton(itemCount, addItem, delItem)
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
