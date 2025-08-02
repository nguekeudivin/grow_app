import 'dart:async';
import 'dart:convert';
import 'package:grow/src/config/app_api.dart';
import 'package:http/http.dart' as http;

class AdsService {
  final String baseUrl;

  AdsService({this.baseUrl = AppApi.data});

  // Method to get all product categories using Completer
  Future<List<dynamic>> items(String orientation) async {
    final completer = Completer<List<dynamic>>();

    final url = '$baseUrl/publicites/$orientation';

    http.get(Uri.parse(url)).then((response) {
      if (response.statusCode == 200) {
        final res = json.decode(response.body);
        // Return the result.
        completer.complete(res['data']);
      } else {
        completer.completeError('Failed to load product categories');
      }
    }).catchError((error) {
      completer.completeError(error.toString());
    });

    return completer.future;
  }

  Future<dynamic> click(dynamic id) async {
    final completer = Completer<dynamic>();
    http
        .post(
      Uri.parse('$baseUrl/publicite/click'),
      body: jsonEncode(
        {'id': id},
      ),
    )
        .then((response) async {
      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        completer.complete(responseBody['data']);
      } else {
        completer.completeError(
          "Une erreur c'est produite au cours d'enregistrement du click",
        );
      }
    }).catchError((error) {
      completer.completeError(
        "Une erreur c'est produite au cours d'enregistrement du click",
      );
    });

    return completer.future;
  }
}
