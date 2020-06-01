import 'package:flutter/material.dart';

class NavigationPanel extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _NavigationPanelState();
  }
}

class _NavigationPanelState extends State<NavigationPanel> {
  final _x = [
    new NavigationItem(name: 'Home', routeName: 'home', icon: Icons.home),
    new NavigationItem(
        name: 'My Addresses', routeName: '/', icon: Icons.ac_unit),
    new NavigationItem(
        name: 'My Orders', routeName: '/', icon: Icons.access_time),
  ];

  int _currentSelected = 0;

  @override
  Widget build(BuildContext context) {
    return Drawer(
        elevation: 20.0,
        child: Container(
            color: Colors.white,
            margin: EdgeInsets.only(top: 45, left: 0.0),
            child: Column(children: [
              Container(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: <Widget>[
                    Card(
                      child: Container(
                        height: 60,
                        width: 60,
                        // child: ,
                        decoration: BoxDecoration(border: Border.all()),
                      ),
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    Text(' Name')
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
