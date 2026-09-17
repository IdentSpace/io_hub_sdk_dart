import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:io_hub_sdk_dart/src/io_hub_models.dart';

class IOHubClient {
  final String server;
  final String token;

  IOHubClient(this.server, this.token);

  /// GET Request
  Future<IOHubResponse?> requestGET(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final path = Uri.parse(
        '$server/api$endpoint',
      ).replace(queryParameters: data);
      final http.Response response = await http.get(
        path,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      final body = jsonDecode(response.body);
      if (body["type"] != "IHCApiResponse") {
        print('Unexpected response format: ${response.body}');
        return null;
      }

      return IOHubResponse.fromJson(body);
    } catch (e) {
      print('Error during GET request: $e');
      return null;
    }
  }

  /// POST Request
  Future<IOHubResponse?> requestPOST(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final path = Uri.parse('$server/api$endpoint');
      final http.Response response = await http.post(
        path,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      final body = jsonDecode(response.body);
      if (body["type"] != "IHCApiResponse") {
        print('Unexpected response format: ${response.body}');
        return null;
      }

      return IOHubResponse.fromJson(body);
    } catch (e) {
      print('Error during POST request: $e');
      return null;
    }
  }

  /// GET State of IO Hub service
  Future<IOHState?> state() async {
    final IOHubResponse? response = await requestGET('/config/state', {});

    if (response != null) {
      return IOHState.fromJson(response.body['state']);
    }
    return null;
  }

  /// GET list of Devices
  Future<List<IOHDevice>> deviceList() async {
    final IOHubResponse? response = await requestGET('/device/list', {});

    try {
      if (response == null) {
        return [];
      }

      final List<IOHDevice> list = (response.body['device'] as List)
          .map((item) => IOHDevice.fromJsonIHC(item))
          .toList();
      return list;
    } catch (e) {
      print("Error during deviceList $e");
      return [];
    }
  }

  /// POST delete single config
  Future<bool> configDelete(String name) async {
    final IOHubResponse? response = await requestPOST('/config/delete', {
      "name": name,
    });

    if (response == null) {
      return false;
    }

    return true;
  }

  /// POST single config value
  Future<void> setConfigValue({
    required String name,
    required String value,
  }) async {
    final IOHubResponse? response = await requestPOST('/config/set', {
      'name': name,
      'value': value,
    });
  }

  /// GET Device State
  Future<IOHDeviceState?> getDeviceState(IOHDevice device) async {
    print(device.id);
    final IOHubResponse? response = await requestGET('/device/state', {
      "uuid": device.id,
    });
    print("Device state response: ${response?.toString()}");
    if (response == null) {
      return null;
    }

    return IOHDeviceState.fromJsonIHC(response.body['device']);
  }

  /// GET Device Event
  Future<void> getDeviceEvent(IOHDevice device, String cmd, String? arg) async {
    final IOHubResponse? response = await requestGET('/device/event', {
      "uuid": device.id,
      "cmd": cmd,
      "arg": arg,
    });

    if (response == null) {
      return;
    }

    print("Device event response: ${response.toString()}");
  }
}
