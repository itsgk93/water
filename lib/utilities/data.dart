import 'package:firebase_auth/firebase_auth.dart';

String mobileNo;
String userName;

List products = [
  {
    "itemName": 'Bisleri',
    "price": 10,
    "url": 'assets/images/bisleri.jpg',
    "quantity": 0
  },
  {
    "itemName": 'Jal Pure',
    "price": 70,
    "url": 'assets/images/jal.png',
    "quantity": 0
  },
  {
    "itemName": 'Kinley',
    "price": 60,
    "url": 'assets/images/kinley.jpg',
    "quantity": 0
  },
  {
    "itemName": 'Local',
    "price": 40,
    "url": 'assets/images/local.png',
    "quantity": 0
  },
  {
    "itemName": 'AquaSmart',
    "price": 50,
    "url": 'assets/images/bisleri.jpg',
    "quantity": 0
  },
];

List cartList = [];

class Area {
  int id;
  String name;

  Area(this.id, this.name);

  static List<Area> getAreas() {
    return <Area>[
      Area(1, 'Sec 46 (Temple Side) Gurgaon'),
      Area(2, 'Sec 46 (Jal Vihar) Gurgaon'),
    ];
  }
}

List addressList = [
  {
    'id': 1,
    'address1': '3189P GF',
    'address2': '',
    'area': 'Sec 46 (Temple Side) Gurgaon'
  },
  {
    'id': 2,
    'address1': '3143',
    'address2': '',
    'area': 'Sec 46 (Temple Side) Gurgaon'
  },
  {
    'id': 3,
    'address1': '3189 ',
    'address2': 'NEAR MARKET',
    'area': 'Sec 46 (Jal Vihar) Gurgaon'
  }
];

var defaultAddressId = 1;

FirebaseUser waterUser;
