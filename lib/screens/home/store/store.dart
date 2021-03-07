import 'dart:convert';
import 'package:mobx/mobx.dart';
import 'package:http/http.dart' as http;
import 'package:water/core/services.dart';
import 'package:water/screens/home/model/model.dart';

part "store.g.dart";

class HomeStore = HomeStoreInstance with _$HomeStore;

abstract class HomeStoreInstance with Store {
  HomeStoreInstance();
  @observable
  List<Vendor> vendorData;

  @observable
  bool hasException = false;

  @observable
  bool hasConnection = true;

  @observable
  String area = "Sec 46 (Temple Side) Gurgaon";

  @action
  init() {}

  @action
  updateArea(val) {
    area = val;
    getVendorDetails();
  }

  @action
  getVendorDetails() {
    Webservice().load(all)?.then((userInfObj) {
      hasException = false;
      vendorData = userInfObj;
    })?.catchError((message) {
      hasException = true;
      String msg = message.toString().substring(11);
      // errorResponse = RequestStatus(
      //   message: msg != null || msg != ''
      //       ? msg
      //       : 'Something went wrong!! Please try again..',
      // );
    });
  }

  Resource get all {
    Map<String, String> params = {"area": area};
    // var uri = Uri.http('jsonplaceholder.typicode.com', '/todos/1', params);
    var link = "https://jsonplaceholder.typicode.com/todos/1";
    return Resource(
        url: link,
        parse: (response) {
          final data = json.decode(response.body) as Map<String, dynamic>;
          final rest = [
            {
              "vendorname": "Supermarket",
              "image":
                  "https://firebasestorage.googleapis.com/v0/b/water-94881.appspot.com/o/vendor001.png?alt=media&token=8cfec547-5fae-4227-8760-1379aff9fba1",
              "deliveryTime": 30,
              "ratingTotal": 3,
              "reviewCount": 30
            },
            {
              "vendorname": "Supermarket",
              "image":
                  "https://firebasestorage.googleapis.com/v0/b/water-94881.appspot.com/o/vendor001.png?alt=media&token=8cfec547-5fae-4227-8760-1379aff9fba1",
              "deliveryTime": 30,
              "ratingTotal": 4,
              "reviewCount": 40
            }
          ];
          List<Vendor> vendorList = [];
          rest.map<List<Vendor>>((val) {
            vendorList.add(Vendor(
                vendorname: val["vendorname"],
                image: val["image"],
                deliveryTime: val['deliveryTime'],
                ratingTotal: val['ratingTotal'],
                reviewCount: val['reviewCount']));
          }).toList();
          return vendorList;
        });
  }
}
