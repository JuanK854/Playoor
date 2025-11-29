import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/bloc/audio_bloc.dart';
import 'package:playoor/bloc/player_bloc.dart';
import 'package:playoor/bloc/settings_bloc.dart';
import 'package:playoor/services/database_helper.dart';
import 'package:playoor/widgets/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isLinux || Platform.isMacOS || Platform.isWindows)
  {
    sqfliteFfiInit();
  }
  else if (Platform.isAndroid||Platform.isIOS)
  {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final playerBloc = PlayerBloc();
    final audioBloc = AudioBloc(DatabaseHelper.instance);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: playerBloc),
        BlocProvider(
          create: (context) =>
              SettingsBloc(audioPlayer: playerBloc.audioPlayer),
        ),
        BlocProvider.value(value: audioBloc),
      ],
      child: const App(),
    );
  }
}