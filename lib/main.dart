import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mourad_ashraf_dayef/core/utils/observers/states_observer.dart';
import 'package:mourad_ashraf_dayef/mourad_ashraf_dayef_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = StatesObserver();
  runApp(MouradAshrafDayefApp());
}
