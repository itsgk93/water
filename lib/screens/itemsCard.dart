import 'package:flutter/material.dart';

class ItemCard extends StatefulWidget {
  final name;
  final price;
  final image;
  Function addAmount;
  Function addItems;
  ItemCard(this.name, this.price, this.image, this.addAmount, this.addItems);

  @override
  _ItemCardState createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  num itemCount = 0;

  addItem() {
    setState(() {
      itemCount = itemCount + 1;
    });
    widget.addAmount(widget.price);
    widget.addItems(1);
  }

  delItem() {
    setState(() {
      itemCount = itemCount == 0 ? itemCount : itemCount - 1;
    });
    widget.addAmount(-(widget.price));
    widget.addItems(-1);
  }

  @override
  Widget build(BuildContext context) {
    print(itemCount);
    return Container(
      margin: EdgeInsets.only(bottom: 10, left: 10, right: 10, top: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          color: Colors.white.withOpacity(.8),
          child: Column(children: <Widget>[
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      // color: Colors.blue.shade100,
                      margin: EdgeInsets.all(10),
                      child: Image.asset(
                        '${widget.image}',
                        height: 70,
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
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              // fontFamily: 'Carnas'
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Container(
                          child: Text(
                            '20 LTR',
                            style: TextStyle(
                              fontSize: 15,
                              // fontWeight: FontWeight.bold,
                              // fontFamily: 'Carnas'
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: <Widget>[
                        Text(
                          '₹ ${widget.price}',
                          style: TextStyle(
                            fontSize: 15,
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
                  Container(
                    margin: EdgeInsets.only(top: 5),
                    child: itemCount == 0
                        ? RaisedButton(
                            onPressed: () {
                              addItem();
                            },
                            color: Colors.white,
                            splashColor: Colors.white,
                            focusColor: Colors.white,
                            hoverColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                                side: BorderSide(color: Colors.blue.shade800)),
                            child: Row(
                              children: <Widget>[
                                Icon(
                                  Icons.add,
                                  size: 15,
                                  color: Colors.blue.shade700,
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  'Add',
                                  style: TextStyle(color: Colors.blue.shade700),
                                ),
                              ],
                            ),
                          )
                        : RaisedButton(
                            onPressed: () {},
                            color: Colors.white,
                            splashColor: Colors.white,
                            focusColor: Colors.white,
                            hoverColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                                side: BorderSide(color: Colors.blue.shade800)),
                            child: Container(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  ButtonTheme(
                                    minWidth: 10.0,
                                    child: FlatButton(
                                        color: Colors.white,
                                        padding: EdgeInsets.all(0),
                                        splashColor: Colors.white,
                                        focusColor: Colors.white,
                                        hoverColor: Colors.white,
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        onPressed: () {
                                          delItem();
                                        },
                                        child: Text(
                                          '-',
                                          style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.blue.shade700),
                                        )),
                                  ),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  Container(
                                    color: Colors.white,
                                    padding: EdgeInsets.all(0),
                                    child: Text(
                                      '$itemCount',
                                      style: TextStyle(
                                          color: Colors.blue.shade700,
                                          fontSize: 14),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  ButtonTheme(
                                    minWidth: 10.0,
                                    // height: 100.0,
                                    child: FlatButton(
                                        padding: EdgeInsets.all(0),
                                        splashColor: Colors.white,
                                        focusColor: Colors.white,
                                        hoverColor: Colors.white,
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        onPressed: () {
                                          addItem();
                                        },
                                        child: Text('+',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.blue.shade700))),
                                  ),
                                ],
                              ),
                            ),
                          ),
                  )
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
