import 'package:io_hub_sdk_dart/io_hub_sdk_dart.dart';
import 'package:test/test.dart';

void main() {
  test('requestGET returns a response', () async {
    final client = IOHubClient('http://localhost:8005', '');
    final IOHState? response = await client.state();

    if (response != null) {
      print('IHC Version: ${response.version}');
    } else {
      print('Failed to fetch IHC state');
    }

    expect(response, isNotNull);
  });
}
