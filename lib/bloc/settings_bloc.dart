import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final AudioPlayer audioPlayer;

  SettingsBloc({required this.audioPlayer})
    : super(const SettingsState(volume: 1.0, speed: 1.0)) {
    on<ChangeVolume>(_onChangeVolume);
    on<ChangeSpeed>(_onChangeSpeed);
  }

  Future<void> _onChangeVolume(
    ChangeVolume event,
    Emitter<SettingsState> emit,
  ) async {
    await audioPlayer.setVolume(event.volume);
    emit(state.copyWith(volume: event.volume));
  }

  Future<void> _onChangeSpeed(
    ChangeSpeed event,
    Emitter<SettingsState> emit,
  ) async {
    await audioPlayer.setPlaybackRate(event.speed);
    emit(state.copyWith(speed: event.speed));
  }
}
