import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kpidrive_test/di/di.dart';
import 'package:kpidrive_test/src/app.dart';

void main() async{
  await initDi();
  await dotenv.load(fileName: '.env');
  runApp(const App());
}