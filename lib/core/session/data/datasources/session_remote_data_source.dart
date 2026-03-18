import 'dart:developer';

import '../../../network/api_manager.dart';
import '../../../network/api_routes.dart';

abstract class SessionRemoteDataSource {
  Future<String?> login();
}

class SessionRemoteDataSourceImpl extends SessionRemoteDataSource {
  final ApiManager _apiManager;

  SessionRemoteDataSourceImpl(this._apiManager);
  @override
  Future<String?> login()async {
    return "";
    // final path = ApiRoutes.login+"e5c9aa13-37ac-4b29-8867-127c1fcedf6b"; //merchantKI/clientId
    // final payload = {
    //   "merchantId":"e5c9aa13-37ac-4b29-8867-127c1fcedf6b"
    // };
    // final encryptedPayload = await CryptoService.encryptPayLoad(payLoad: payload);
    // print("encryptedPayload : $encryptedPayload");
    // final response = await _apiManager.postRaw(path, rawBody: encryptedPayload);
    // print("response login : $response");
    // final _token = await CryptoService.decryptPayload(payLoad: response.data["data"]);
    // print("_token : $_token");
    // return _token;

  }
}