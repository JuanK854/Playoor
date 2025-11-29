import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/bloc/player_bloc.dart';
import 'package:playoor/bloc/settings_bloc.dart';
import 'package:playoor/widgets/app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final playerBloc = PlayerBloc();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: playerBloc),
        BlocProvider(
          create: (context) =>
              SettingsBloc(audioPlayer: playerBloc.audioPlayer),
        ),
      ],
      child: const App(),
    );
  }
}
