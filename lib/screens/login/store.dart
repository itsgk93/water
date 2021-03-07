import 'dart:convert';
import 'package:mobx/mobx.dart';
import 'package:http/http.dart' as http;
import 'package:water/core/services.dart';

part "store.g.dart";

class CreateUserStore = CreateUserStoreInstance with _$CreateUserStore;

abstract class CreateUserStoreInstance with Store {
  CreateUserStoreInstance();

  @observable
  bool hasException = false;
  bool hasConnection = true;

  @action
  init() {}

  @action
  createUser(body) async {
    var link = "https://localhost:3000/api/updateUser";
    Webservice().post(link, body: body).then((res) {
      hasException = false;
    }).catchError((msg) {
    });
  }
}
