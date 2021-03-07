import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/utilities/constants.dart';

class Resource<T> {
  final url;
  T Function(Response response) parse;

  Resource({this.url, this.parse});
}

// getUser() async {
//   final prefs = await SharedPreferences.getInstance();
//   final id = prefs.getString('userId') ?? 0;
//   return id;
// }

// getToken() async {
//   final prefs = await SharedPreferences.getInstance();
//   final id = prefs.getString('tokenId') ?? '';
//   return id;
// }

class Webservice {
  Future<T> load<T>(Resource<T> resource) async {
    try {
      final response =
          await http.get(resource.url).timeout(const Duration(seconds: 20));
      // final res = json.decode(response.body);
      // if (res['status'] == 200) {
      //   return resource.parse(response);
      // } else {
      //   String msg = res['code']['message'].toString();
      //   throw Exception(msg != null || msg != '' ? msg : 'Failed to load data');
      // }
      return resource.parse(response);
    } on TimeoutException catch (_) {
      throw Exception('Something went wrong !! Please try again.. ');
    } on SocketException catch (_) {
      throw Exception('Something went wrong !! Please try again.. ');
    }
  }

  Future<T> post<T>(String url, {body}) async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        final response = await http
            .post(url, body: body)
            .timeout(const Duration(seconds: 20));
        final res = json.decode(response.body);
        if (res['status'] == 200) {
          return res;
        } else {
          String msg = res['code']['message'].toString();
          throw Exception(msg != null || msg != ''
              ? msg
              : 'Something went wrong !! Please try again.. ');
        }
      }
    } on TimeoutException catch (_) {
      errorMessage = 'timeout';
      throw Exception('Something went wrong !! Please try again.. ');
    } on SocketException catch (_) {
      throw Exception('Something went wrong !! Please try again.. ');
    }
  }
}
