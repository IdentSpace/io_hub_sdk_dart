import 'package:io_hub_sdk_dart/src/utils/helpers.dart';

class IOHubResponse {
  final int statusCode;
  final Map<String, dynamic> body;
  final Map<String, dynamic> error;

  IOHubResponse({
    this.statusCode = 0,
    this.body = const {},
    this.error = const {},
  });

  factory IOHubResponse.fromJson(Map<String, dynamic> json) {
    return IOHubResponse(
      statusCode: json['statusCode'] ?? 0,
      body: json['data'] ?? {},
      error: json['errors'] ?? {},
    );
  }

  @override
  String toString() {
    return 'IOHubResponse(statusCode: $statusCode, body: $body, error: $error)';
  }
}

class IOHState {
  final String version;

  IOHState({required this.version});

  factory IOHState.fromJson(Map<String, dynamic> json) {
    return IOHState(version: json['version'] as String);
  }
}

///
/// IO Hub Device klass mapped
///
class IOHDevice {
  final String id;
  final String? name;
  final String? host;
  final int? baudrate;
  final int? channel;
  final int? driverId;
  final String? driverName;
  final int? typeId;
  final String? typeSlug;
  IOHDeviceState? state;

  IOHDevice({
    required this.id,
    this.name,
    this.host,
    this.driverId,
    this.baudrate,
    this.channel,
    this.driverName,
    this.typeId,
    this.typeSlug,
  });

  Future<void> getState() async {}

  factory IOHDevice.fromJsonIHC(Map<String, dynamic> json) {
    return IOHDevice(
      id: json['id'] as String,
      host: json['device_host'] as String?,
      baudrate: Parser.asInt(json['baudrate']),
      channel: Parser.asInt(json['channel']) ?? 0,
      driverId: Parser.asInt(json['device_driver']),
      driverName: json['device_driver_name'] as String?,
      typeId: Parser.asInt(json['device_type']),
      name: json['name'] as String?,
      typeSlug: json['device_type_name'] as String?,
    );
  }
}

///
/// State of IO Hub Device
class IOHDeviceState {
  final String? state;
  final String? message;
  final dynamic rawData;
  final bool powerState;
  late DateTime timestamp;

  IOHDeviceState({
    required this.state,
    required this.message,
    required this.rawData,
    required this.powerState,
  }) {
    timestamp = DateTime.now();
  }

  factory IOHDeviceState.fromJsonIHC(Map<String, dynamic> json) {
    return IOHDeviceState(
      state: json['state'] as String?,
      message: json['message'] as String?,
      rawData: json['raw_data'],
      powerState: json['power_state'] == null
          ? false
          : json['power_state'] as bool,
    );
  }

  @override
  String toString() {
    return 'IOHDeviceState(state: $state, message: $message, rawData: $rawData, powerState: $powerState, timestamp: $timestamp)';
  }
}

// TODO: Implement
class IOHDeviceType {}

// TODO: Implement
class IOHDriver {}
