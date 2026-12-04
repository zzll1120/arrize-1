import 'package:flutter/material.dart';
class DownloadPage extends StatelessWidget {
  const DownloadPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("下载管理")), body: const Center(child: Text("视频下载保存到手机")));
  }
}
