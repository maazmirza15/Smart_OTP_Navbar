import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class result extends StatefulWidget {
  final String scannedData;
  const result({super.key, required this.scannedData});

  @override
  State<result> createState() => _resultState();
}

class _resultState extends State<result> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("scan data"),
      ),
      body: Center(
        child: Text(widget.scannedData),
      ),
    );
  }
}
