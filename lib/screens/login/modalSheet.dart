import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/screens/home/index.dart';
import 'package:water/screens/login/store.dart';
import 'package:water/utilities/data.dart';
// import 'package:water/screens/payment.dart';

modalBottomSheetMenu(context, user, auth) async {
  await showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      context: context,
      isDismissible: false,
      builder: (builder) {
        return UpdateProfile(user, auth);
      });
}

class UpdateProfile extends StatefulWidget {
  final FirebaseUser user;
  final FirebaseAuth auth;
  UpdateProfile(this.user, this.auth);

  @override
  _UpdateProfileState createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  TextEditingController _controller1 = new TextEditingController();
  TextEditingController _controller2 = new TextEditingController();
  UserUpdateInfo userUpdateInfo = new UserUpdateInfo();
  final db = Firestore.instance;
  final store = CreateUserStore();

  String name = '';
  String email = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _controller1.addListener(() {
      setState(() {
        name = _controller1.text;
      });
    });
    _controller2.addListener(() {
      setState(() {
        email = _controller2.text;
      });
    });
    return Container(
        color: Colors.black12.withOpacity(.06),
        height: MediaQuery.of(context).size.height * .8,
        child: Stack(children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Profile Name',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                )),
                            Row(
                              children: <Widget>[
                                Expanded(
                                    child: TextField(
                                  controller: _controller1,
                                  keyboardType: TextInputType.text,
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    // hintText: "House/Flat No'...",
                                    hintStyle: TextStyle(color: Colors.black26),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 16.0),
                                )),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Email Address',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                )),
                            Row(
                              children: <Widget>[
                                Expanded(
                                    child: TextField(
                                  controller: _controller2,
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    // hintText: "Society/Landmark...",
                                    hintStyle: TextStyle(color: Colors.black26),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 16.0),
                                )),
                              ],
                            ),
                          ],
                        ),
                      ),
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
            child: Center(
              child: RaisedButton(
                padding: EdgeInsets.fromLTRB(40, 10, 40, 10),
                onPressed: () {
                  widget.user.updateEmail(email);
                  userUpdateInfo.displayName = name;
                  widget.user.updateProfile(userUpdateInfo);
                  addData(widget.user);
                  Navigator.pushReplacementNamed(context, 'home');
                },
                child: Text(
                  'Save Details',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 17),
                ),
                color: Colors.blue.shade800,
                shape: StadiumBorder(),
              ),
            ),
          )
        ]));
  }

  addData(x) {
    final body = {
      "userid": x.uid,
      "username": x.displayName,
      "email": x.email,
      'phone': x.phoneNumber,
    };
    print(body);
    store.createUser(body);
  }
}
