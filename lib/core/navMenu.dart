import 'package:flutter/material.dart';
import 'package:water/utilities/data.dart';

class NavigationPanel extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _NavigationPanelState();
  }
}

class _NavigationPanelState extends State<NavigationPanel> {
  final _x = [
    new NavigationItem(name: 'HOME', routeName: 'home', icon: Icons.home),
    new NavigationItem(
        name: 'MY ADDRESS', routeName: 'address', icon: Icons.pin_drop),
    new NavigationItem(
        name: 'MY ORDERS', routeName: '/', icon: Icons.chrome_reader_mode),
    new NavigationItem(
        name: 'ABOUT US', routeName: 'aboutus', icon: Icons.business),
    new NavigationItem(
        name: 'SUPPORT ', routeName: 'support', icon: Icons.contact_phone),
  ];

  int _currentSelected = 0;
  final firstName = userName != null ? userName.split(' ')[0] : 'User';
  final lastName = userName != null ? userName.split(' ')[1] : 'Name';

  @override
  Widget build(BuildContext context) {
    return Drawer(
        elevation: 20.0,
        child: Container(
            color: Colors.white,
            margin: EdgeInsets.only(top: 45, left: 0.0),
            child: Column(children: [
              Container(
                padding: EdgeInsets.all(5),
                child: Row(
                  children: <Widget>[
                    RaisedButton(
                      color: Colors.indigo.shade200,
                      padding: EdgeInsets.all(20),
                      child: Text(
                        lastName != ''
                            ? '${firstName.substring(0, 1)}${lastName.substring(0, 1)}'
                            : '${firstName.substring(0, 2)}',
                        style: TextStyle(
                            fontSize: 40, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {},
                      shape: CircleBorder(),
                    ),
                    SizedBox(
                      width: 18,
                    ),
                    Text(
                      lastName != ''
                          ? (userName != null
                              ? '$firstName\n$lastName'
                              : 'Customer')
                          : (userName != null ? '$firstName' : 'Customer'),
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Divider(
                color: Colors.black26,
              ),
              ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.only(top: 10.0, left: 0),
                separatorBuilder: (context, index) => Divider(
                  color: Colors.white,
                  height: .6,
                  thickness: 0.3,
                  indent: 50.0,
                ),
                addRepaintBoundaries: true,
                addSemanticIndexes: true,
                itemCount: _x.length,
                itemBuilder: (context, index) {
                  return Container(
                      // color: Col
                      child: ListTile(
                    contentPadding: EdgeInsets.only(left: 10),
                    dense: true,
                    title: Text(
                      _x[index].name,
                      style: TextStyle(
                          fontFamily: 'SF_UI',
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: _currentSelected == index
                              ? FontWeight.bold
                              : FontWeight.normal),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, _x[index].routeName);
                    },
                    leading: Icon(
                      _x[index].icon,
                      color: Colors.black,
                      size: 30,
                    ),
                  ));
                },
              )
            ])));
  }
}

class NavigationItem {
  String name;
  IconData icon;
  String routeName;

  NavigationItem({this.name, this.icon, this.routeName});
}
