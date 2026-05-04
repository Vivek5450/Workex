import 'package:flutter/material.dart';

Future<Object?> kNavigator(BuildContext context, var page) async {
  return await Navigator.push(context, MaterialPageRoute(builder: (context) => page));
}

Future kNavigatorPushNamed(BuildContext context, String route, {Object? arguments}) async {
  return await Navigator.pushNamed(context, route, arguments: arguments);
}

void kNavigatorReplace(BuildContext context, var page) {
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page));
}

void kNavigatorReplacementName(BuildContext context, String page) {
  Navigator.pushReplacementNamed(context, page);
}

Future<Object?> kNavigatorPushNamedRemoveUntil(BuildContext context, var route) async {
  return await Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => false);
}

void kNavigatorPushRemove(BuildContext context, var page) {
  Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page), (route) => false);
}

