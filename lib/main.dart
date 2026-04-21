import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mourad_ashraf_dayef/core/dependency_injection/dependency_injection.dart';
import 'package:mourad_ashraf_dayef/core/utils/observers/states_observer.dart';
import 'package:mourad_ashraf_dayef/firebase_options.dart';
import 'package:mourad_ashraf_dayef/mourad_ashraf_dayef_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DependencyInjection.init();
  Bloc.observer = StatesObserver();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MouradAshrafDayefApp());
}
