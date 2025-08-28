import 'package:flutter/material.dart';
import 'package:flutter3_g3/pages/page1.dart';
import 'package:flutter3_g3/pages/page2.dart';
import 'package:flutter3_g3/pages/page3.dart';
import 'package:flutter3_g3/ui_model/nav_item.dart';

List<NavItem> navItems = [
  NavItem(title: 'Home', icon: Icons.home, page: Page1()),
  NavItem(title: 'Notifications', icon: Icons.notifications, page: Page2()),
  NavItem(title: 'Settings', icon: Icons.settings, page: Page3()),
];

List<Color> scaffoldColors = [
  Colors.blue[100]!,
  Colors.red[100]!,
  Colors.green[100]!,
];

List<Widget> containers = [
  Container(width: 300, color: Colors.red[100]),
  Container(width: 300, color: Colors.blue[100]),
  Container(width: 300, color: Colors.green[100]),
  Container(width: 300, color: Colors.deepPurple[100]),
  Container(width: 300, color: Colors.deepOrange[100]),
];