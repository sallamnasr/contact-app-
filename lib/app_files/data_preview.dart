import 'package:flutter/material.dart';

abstract class DataPreview extends StatefulWidget {
  late String? text;

  DataPreview({required this.text});

  @override
  State<DataPreview> createState() => _DataPreviewState();
}

class _DataPreviewState extends State<DataPreview> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text!,
      style: TextStyle(
        color: Color(0xffFFF1D4),
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }
}

class UserName extends DataPreview {
  UserName({String? text = "User Name"}) : super(text: text);
}

class UserEmail extends DataPreview {
  UserEmail({String? text = "example@email.com"}) : super(text: text);
}

class UserPhoneNumber extends DataPreview {
  UserPhoneNumber({String? text = "+200000000000"}) : super(text: text);
}
