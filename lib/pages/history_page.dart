import 'package:flutter/material.dart';
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("历史录像")), body: const Center(child: Text("录像列表区域，对接getFileList")));
  }
}
