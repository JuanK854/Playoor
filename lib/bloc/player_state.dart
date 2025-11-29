import 'package:equatable/equatable.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../model/audio_item.dart';

abstract class BlocPlayerState extends Equatable {
  const BlocPlayerState();

  @override
  List<Object?> get props => [];
}

class PlayerInitial extends BlocPlayerState {}

class PlayerLoaded extends BlocPlayerState {
  final List<AudioItem> audioList;
  final int currentIndex;
  final Duration position;
  final Duration duration;
  final PlayerState playerState;
  final Color wormColor;
  final bool isLoading;
  final bool shouldAnimateSwiper;

  const PlayerLoaded({
    required this.audioList,
    required this.currentIndex,
    required this.position,
    required this.duration,
    required this.playerState,
    required this.wormColor,
    this.isLoading = false,
    this.shouldAnimateSwiper = false,
  });

  AudioItem get currentAudio => audioList[currentIndex];

  bool get isPlaying => playerState == PlayerState.playing;

  double get progressPercent {
    if (duration.inMilliseconds == 0) return 0.0;
    return position.inMilliseconds / duration.inMilliseconds;
  }

  PlayerLoaded copyWith({
    List<AudioItem>? audioList,
    int? currentIndex,
    Duration? position,
    Duration? duration,
    PlayerState? playerState,
    Color? wormColor,
    bool? isLoading,
    bool? shouldAnimateSwiper,
  }) {
    return PlayerLoaded(
      audioList: audioList ?? this.audioList,
      currentIndex: currentIndex ?? this.currentIndex,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      playerState: playerState ?? this.playerState,
      wormColor: wormColor ?? this.wormColor,
      isLoading: isLoading ?? this.isLoading,
      shouldAnimateSwiper: shouldAnimateSwiper ?? false,
    );
  }

  @override
  List<Object?> get props => [
    audioList,
    currentIndex,
    position,
    duration,
    playerState,
    wormColor,
    isLoading,
    shouldAnimateSwiper,
  ];
}
