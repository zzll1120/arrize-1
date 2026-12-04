import 'package:http/http.dart' as http;

class DashcamService {
  static const String base = "http://192.168.43.68";
  static const String streamUrl = "$base/stream.mjpg";
  static const String fileListUrl = "$base/filelist";

  bool connected = false;

  Future<bool> testConnect() async {
    try {
      final resp = await http.get(Uri.parse("$base/ping")).timeout(const Duration(seconds: 3));
      connected = resp.statusCode == 200;
      return connected;
    } catch (_) {
      connected = false;
      return false;
    }
  }

  Future<List<String>> getFileList() async {
    try {
      final resp = await http.get(Uri.parse(fileListUrl));
      if (resp.statusCode == 200) {
        return resp.body.split("\n").where((e) => e.isNotEmpty).toList();
      }
    } catch (_) {}
    return [];
  }
}
