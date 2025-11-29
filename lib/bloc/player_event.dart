import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:equatable/equatable.dart';
import '../model/audio_item.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object?> get props => [];
}

class InitializePlayer extends PlayerEvent {
  final List<AudioItem> audioList;
  final Color initialColor;

  const InitializePlayer({required this.audioList, required this.initialColor});

  @override
  List<Object?> get props => [audioList, initialColor];
}

class LoadAudio extends PlayerEvent {
  final int index;

  const LoadAudio(this.index);

  @override
  List<Object?> get props => [index];
}

class PlayPauseAudio extends PlayerEvent {
  const PlayPauseAudio();
}

class NextAudio extends PlayerEvent {
  const NextAudio();
}

class AutoNextAudio extends PlayerEvent {
  const AutoNextAudio();
}

class PreviousAudio extends PlayerEvent {
  const PreviousAudio();
}

class SeekAudio extends PlayerEvent {
  final Duration position;

  const SeekAudio(this.position);

  @override
  List<Object?> get props => [position];
}

class ChangeAudioIndex extends PlayerEvent {
  final int index;

  const ChangeAudioIndex(this.index);

  @override
  List<Object?> get props => [index];
}

class UpdatePosition extends PlayerEvent {
  final Duration position;

  const UpdatePosition(this.position);

  @override
  List<Object?> get props => [position];
}

class UpdateDuration extends PlayerEvent {
  final Duration duration;

  const UpdateDuration(this.duration);

  @override
  List<Object?> get props => [duration];
}

class UpdatePlayerState extends PlayerEvent {
  final PlayerState playerState;

  const UpdatePlayerState(this.playerState);

  @override
  List<Object?> get props => [playerState];
}
