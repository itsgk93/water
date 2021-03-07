import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_otp/flutter_otp.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_text/gradient_text.dart';
import 'package:water/screens/login/bezier.dart';
import 'package:water/screens/login/otp.dart';
import 'package:water/utilities/data.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Future<bool> loginUser(String phone, BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
    FirebaseAuth _auth = FirebaseAuth.instance;

    _auth.verifyPhoneNumber(
        phoneNumber: phone,
        timeout: Duration(seconds: 60),
        verificationCompleted: null,
        // (AuthCredential credential) async {
        //   Navigator.of(context).pop();
        //   AuthResult result = await _auth.signInWithCredential(credential);
        //   FirebaseUser user = result.user;

        //   if (user != null) {
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //             builder: (context) => Home(
        //                   user: user,
        //                 )));
        //   } else {
        //     print("Error");
        //   }

        //   //This callback would gets called when verification is done auto maticlly
        // },
        verificationFailed: (AuthException exception) {
          print(exception.message);
        },
        codeSent: (String verificationId, [int forceResendingToken]) {
          Navigator.pop(context);

          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => OTP(verificationId: verificationId)));
        },
        codeAutoRetrievalTimeout: null);
  }

  Gradient gradient = LinearGradient(colors: [
    Color.fromRGBO(15, 94, 156, 1),
    Color.fromRGBO(28, 163, 236, 1)
  ]);

  String mobile = '';
  String error = '';

  @override
  Widget build(BuildContext context) {
    double phoneSize = window.physicalSize.height;
    double mt = phoneSize < 1600 ? 140 : 200;
    return Scaffold(
      body: Container(
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Stack(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.fromLTRB(40, mt, 40, 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        GradientText(
                          'PaaniG',
                          gradient: gradient,
                          style: TextStyle(
                            fontSize: 42,
                            shadows: [
                              Shadow(
                                  color: Colors.black26,
                                  offset: Offset(0, 3),
                                  blurRadius: 3)
                            ],
                            fontFamily: 'Carnas',
                          ),
                        ),
                        Text(
                          'hai na paani easy',
                          style: GoogleFonts.ubuntu(
                              fontSize: 16,
                              color: Colors.black,
                              fontStyle: FontStyle.italic),
                        ),
                        SizedBox(height: 30.0),
                        Container(
                            height: phoneSize < 1600
                                ? MediaQuery.of(context).size.height * .20
                                : MediaQuery.of(context).size.height * .3,
                            child: Container(
                                child: Image(
                              width: MediaQuery.of(context).size.width,
                              image: NetworkImage(
                                  "https://firebasestorage.googleapis.com/v0/b/water-94881.appspot.com/o/icon.png?alt=media&token=0abd07d1-3703-4651-ab5d-862fd5af16e4"),
                            ))),
                        SizedBox(
                          height: 25,
                        )
                      ],
                    ),
                  ),
                  Positioned(
                      top: -MediaQuery.of(context).size.height * .15,
                      right: -MediaQuery.of(context).size.width * .4,
                      child: BezierContainer()),
                ],
              ),

              // Divider(color: Colors.blueGrey),
              Container(
                padding: EdgeInsets.all(20),
                width: MediaQuery.of(context).size.width,
                // height: 130,
                child: Column(
                  children: <Widget>[
                    // SizedBox(
                    //   height: 10,
                    // ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Get Started with PaaniG',
                        style: GoogleFonts.ubuntu(
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Row(
                      children: <Widget>[
                        // 8791
                        Text(
                          '+91',
                          style: GoogleFonts.ubuntu(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: TextFormField(
                            // keyboardAppearance: ,
                            style: TextStyle(color: Colors.black, fontSize: 20),
                            cursorColor: Colors.blue,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Mobile',
                            ),
                            maxLength: 10,
                            onChanged: (text) {
                              validateMobile(text);

                              // do hing with text
                            },
                            onFieldSubmitted: (text) {
                              validateMobile(text);
                            },
                            textInputAction: TextInputAction.next,

                            // validator: validateMobile,
                          ),
                        ),
                      ],
                    ),
                    error == '' && mobile.length == 10
                        ? RaisedButton(
                            disabledColor: Colors.grey,
                            color:
                                mobile.length == 10 ? Colors.blue : Colors.grey,
                            textColor: mobile.length == 10
                                ? Colors.white
                                : Colors.black45,
                            onPressed: () {
                              // otp.sendOtp(mobile);
                              mobile.length == 10
                                  ? loginUser('+91$mobile', context)
                                  : null;
                            },
                            shape: StadiumBorder(),
                            child: Text('Next'),
                          )
                        : Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              margin: EdgeInsets.only(left: 40, top: 5),
                              child: Text(
                                error,
                                style: GoogleFonts.ubuntu(
                                  fontSize: 16,
                                  color: Colors.red.shade900,
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  String validateMobile(String value) {
    String patttern = r'(^(?:[+0]9)?[0-9]{10}$)';
    RegExp regExp = new RegExp(patttern);
    if (!regExp.hasMatch(value)) {
      setState(() {
        error = 'Please enter valid mobile number';
      });
    } else {
      setState(() {
        error = '';
        mobile = value;
        mobileNo = mobile;
      });
    }
    return null;
  }
}
