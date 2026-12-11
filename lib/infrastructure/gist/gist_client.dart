import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';

class GistClient {
  final String url;
  final String accessToken;
  final String file;

  GistClient(this.url, this.accessToken, this.file);

  Future<String> read() async {
    final response = await get(Uri.parse(url));
    final statusCode = response.statusCode;
    if (statusCode != 200) {
      throw HttpException('Read failed with status $statusCode.');
    }
    final Map<String, dynamic> body = json.decode(response.body);
    return body['files'][file]['content'];
  }

  Future<void> write(String content) async {
    final response = await patch(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $accessToken'},
      body: json.encode({
        'files': {
          file: {'content': content},
        },
      }),
    );
    final statusCode = response.statusCode;
    if (response.statusCode != 200) {
      throw HttpException('Write failed with status $statusCode.');
    }
  }
}
