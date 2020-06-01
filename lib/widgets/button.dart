import 'package:flutter/material.dart';

class AddButton extends StatelessWidget {
  num itemCount;
  Function addItem;
  Function delItem;
  AddButton(this.itemCount, this.addItem, this.delItem);

  @override
  Widget build(BuildContext context) {
    return Container(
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
                                fontSize: 20, color: Colors.blue.shade700),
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
                            color: Colors.blue.shade700, fontSize: 14),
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
                                  fontSize: 20, color: Colors.blue.shade700))),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
