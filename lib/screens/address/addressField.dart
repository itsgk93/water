import 'package:flutter/material.dart';

class AddressField extends StatefulWidget {
  final x;
  final Function showPopupMenu;
  final radioVal;
  Function addressChangeHandler;
  AddressField(
      this.x, this.showPopupMenu, this.radioVal, this.addressChangeHandler);
  @override
  _AddressFieldState createState() => _AddressFieldState();
}

class _AddressFieldState extends State<AddressField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            width: MediaQuery.of(context).size.width - 30,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Container(
                color: widget.radioVal == widget.x['id']
                    ? Colors.indigo.shade100
                    : Colors.black12,
                padding: EdgeInsets.only(
                  top: 10,
                  left: 0,
                  right: 10,
                  bottom: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.all(0),
                          child: Radio(
                            activeColor: Colors.green.shade700,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            groupValue: widget.radioVal,
                            onChanged: (value) {
                              widget.addressChangeHandler(value);
                            },
                            value: widget.x['id'],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              widget.x['address2'] != ''
                                  ? widget.x['address1'] +
                                      ', ${widget.x['address2']}'
                                  : widget.x['address1'] + '',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 4,
                            ),
                            Text(
                              widget.x['area'],
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                        onTapDown: (TapDownDetails details) {
                          widget.showPopupMenu(
                              details.globalPosition, widget.x['id']);
                        },
                        child: Icon(
                          Icons.more_vert,
                          color: Colors.indigo.shade900,
                        ))
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
