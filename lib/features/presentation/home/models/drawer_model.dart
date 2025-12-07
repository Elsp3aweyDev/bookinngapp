import 'package:flutter/cupertino.dart';

class DrawerModel {
  final Icon theIcon;
  final String title;
  final void Function(BuildContext)? ontap; // Ensure BuildContext is accepted

  DrawerModel({this.ontap, required this.theIcon, required this.title});
}
