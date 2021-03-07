import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:water/screens/cart/addressBar.dart';
import 'package:water/screens/cart/cartItems.dart';
import 'package:water/screens/cart/order.dart';
import 'package:water/utilities/data.dart';

modalBottomSheetMenu(context) async {
  int totalAmount = 0;
  int deliveryFee = 25;
  cartList.forEach((i) {
    totalAmount = totalAmount + (i['price'] * i['quantity']);
  });
  await showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      context: context,
      builder: (builder) {
        return CartPage(totalAmount, deliveryFee, context);
      });
}

class CartPage extends StatefulWidget {
  final int totalAmount;
  final int deliveryFee;
  final newContext;
  CartPage(this.totalAmount, this.deliveryFee, this.newContext);

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  Razorpay _razorpay;

  bool radioValue = true;
  String paymentKeyName = "PAY NOW";

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    super.dispose();
    _razorpay.clear();
  }

  void openCheckout() async {
    var options = {
      'key': 'rzp_test_G5M4Ln1NFwkK0Z',
      'amount': widget.totalAmount * 100,
      'name': 'Water Tech.',
      'description': '',
      'prefill': {
        'contact': waterUser != null ? waterUser.phoneNumber : '8888888888',
        'email': 'test@razorpay.com'
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint(e);
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    orderModalBottomSheetMenu(widget.newContext);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(
        msg: "ERROR: " + response.code.toString() + " - " + response.message,
        timeInSecForIosWeb: 4);
    setState(() {
      paymentKeyName = "RETRY";
    });
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(
        msg: "EXTERNAL_WALLET: " + response.walletName, timeInSecForIosWeb: 4);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black12.withOpacity(.06),
      height: MediaQuery.of(context).size.height * .7,
      child: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              AddressBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(top: 20),
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: cartList != null
                              ? cartList
                                  .map<Widget>((item) {
                                    return CartItems(
                                      item['itemName'],
                                      item['price'],
                                      item['quantity'],
                                    );
                                  })
                                  .where((child) => child != null)
                                  .toList()
                              : null,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        color: Colors.white.withOpacity(.6),
                        padding: EdgeInsets.all(10),
                        height: 60,
                        child: Row(
                          children: <Widget>[
                            Container(
                              margin: EdgeInsets.only(left: 3, right: 10),
                              child: Icon(
                                Icons.insert_comment,
                                size: 15,
                                color: Colors.black,
                              ),
                            ),
                            Expanded(
                                child: TextField(
                              // autofocus: true,
                              decoration: InputDecoration(
                                hintText: "Any Instructions...",
                                border: InputBorder.none,
                                hintStyle: TextStyle(color: Colors.black26),
                              ),
                              style: TextStyle(
                                  color: Colors.black, fontSize: 16.0),
                            )),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        color: Colors.deepOrange.withOpacity(.1),
                        padding: EdgeInsets.all(10),
                        height: 80,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                height: 12,
                                width: 12,
                                margin: EdgeInsets.only(left: 3, right: 15),
                                padding: EdgeInsets.all(0),
                                child: Checkbox(
                                  checkColor: Colors.white,
                                  activeColor: Colors.green.shade700,
                                  onChanged: (val) {
                                    setState(() {
                                      radioValue = val;
                                    });
                                  },
                                  value: radioValue,
                                )),
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'No Contact Delivery',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Partner will check with you and leave the\norder outside your door.',
                                      style: TextStyle(
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        color: Colors.white.withOpacity(.6),
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'PAYMENT DETAILS',
                              style: TextStyle(color: Colors.grey),
                            ),
                            SizedBox(
                              height: 13,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text('Total'),
                                Text(
                                  '₹ ${widget.totalAmount}',
                                )
                              ],
                            ),
                            Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text('Delivery Fee'),
                                Text(
                                  '₹ ${widget.deliveryFee}',
                                )
                              ],
                            ),
                            Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  'To Pay',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '₹ ${widget.totalAmount + widget.deliveryFee}',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 160,
                      )
                    ],
                  ),
                ),
              ),
            ],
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
              padding: EdgeInsets.all(20),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '₹ ${widget.totalAmount}',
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
                      onPressed: () {
                        // Navigator.pushNamed(context, 'payment');
                        openCheckout();
                        // orderModalBottomSheetMenu(context);
                      },
                      color: Colors.white,
                      child: Container(
                        height: 30,
                        child: Center(
                          child: Text(
                            paymentKeyName,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                    ),
                  ]),
            ),
          ),
        ],
      ),
    );
  }
}
