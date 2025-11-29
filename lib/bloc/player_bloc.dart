import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/audio_item.dart';
import 'player_event.dart';
import 'player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, BlocPlayerState> {
  final AudioPlayer audioPlayer = AudioPlayer();
  StreamSubscription? _positionSubscription;
  StreamSubscription? _durationSubscription;
  StreamSubscription? _stateSubscription;
  StreamSubscription? _completeSubscription;

  PlayerBloc() : super(PlayerInitial()) {
    on<InitializePlayer>(_onInitializePlayer);
    on<LoadAudio>(_onLoadAudio);
    on<PlayPauseAudio>(_onPlayPauseAudio);
    on<NextAudio>(_onNextAudio);
    on<PreviousAudio>(_onPreviousAudio);
    on<SeekAudio>(_onSeekAudio);
    on<ChangeAudioIndex>(_onChangeAudioIndex);
    on<UpdatePosition>(_onUpdatePosition);
    on<UpdateDuration>(_onUpdateDuration);
    on<UpdatePlayerState>(_onUpdatePlayerState);
    on<AutoNextAudio>(_onAutoNextAudio);

    _setupListeners();
  }

  void _setupListeners() {
    _stateSubscription = audioPlayer.onPlayerStateChanged.listen((playerState) {
      add(UpdatePlayerState(playerState));
    });

    _positionSubscription = audioPlayer.onPositionChanged.listen((position) {
      add(UpdatePosition(position));
    });

    _durationSubscription = audioPlayer.onDurationChanged.listen((duration) {
      add(UpdateDuration(duration));
    });

    _completeSubscription = audioPlayer.onPlayerComplete.listen((_) {
      if (state is PlayerLoaded) {
        add(AutoNextAudio());
      }
    });
  }

  Future<void> _onInitializePlayer(
      InitializePlayer event,
      Emitter<BlocPlayerState> emit,
      ) async {
    final initialState = PlayerLoaded(
      audioList: event.audioList,
      currentIndex: 0,
      position: Duration.zero,
      duration: Duration.zero,
      playerState: PlayerState.stopped,
      wormColor: event.initialColor,
    );

    emit(initialState);
  }

  Future<void> _onLoadAudio(
      LoadAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      emit(currentState.copyWith(isLoading: true));
      emit(
        currentState.copyWith(
          currentIndex: event.index,
          isLoading: false,
          position: Duration.zero,
        ),
      );
    }
  }

  Future<void> _onPlayPauseAudio(
      PlayPauseAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;

      if (currentState.playerState == PlayerState.playing) {
        await audioPlayer.pause();
      } else {
        if (currentState.playerState == PlayerState.stopped) {
          await audioPlayer.stop();
          await audioPlayer.setSource(
            AssetSource(currentState.currentAudio.assetPath ?? ''),
          );
          await Future.delayed(Duration(milliseconds: 150));
        }

        if (currentState.position >= currentState.duration &&
            currentState.duration != Duration.zero) {
          await audioPlayer.seek(Duration.zero);
        }

        await audioPlayer.resume();
      }
    }
  }

  Future<void> _onNextAudio(
      NextAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      int newIndex =
          (currentState.currentIndex + 1) % currentState.audioList.length;

      emit(
        currentState.copyWith(
          currentIndex: newIndex,
          position: Duration.zero,
          duration: Duration.zero,
        ),
      );

      await _loadAndPlay(newIndex, currentState.audioList);
    }
  }

  Future<void> _onAutoNextAudio(
      AutoNextAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      int newIndex =
          (currentState.currentIndex + 1) % currentState.audioList.length;

      emit(
        currentState.copyWith(
          currentIndex: newIndex,
          position: Duration.zero,
          duration: Duration.zero,
          shouldAnimateSwiper: true,
        ),
      );

      await _loadAndPlay(newIndex, currentState.audioList);
    }
  }

  Future<void> _onPreviousAudio(
      PreviousAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      int newIndex = currentState.currentIndex - 1;
      if (newIndex < 0) {
        newIndex = currentState.audioList.length - 1;
      }

      emit(
        currentState.copyWith(
          currentIndex: newIndex,
          position: Duration.zero,
          duration: Duration.zero,
        ),
      );

      await _loadAndPlay(newIndex, currentState.audioList);
    }
  }

  Future<void> _onSeekAudio(
      SeekAudio event,
      Emitter<BlocPlayerState> emit,
      ) async {
    await audioPlayer.seek(event.position);
  }

  Future<void> _onChangeAudioIndex(
      ChangeAudioIndex event,
      Emitter<BlocPlayerState> emit,
      ) async {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;

      emit(
        currentState.copyWith(
          currentIndex: event.index,
          position: Duration.zero,
          duration: Duration.zero,
        ),
      );

      await _loadAndPlay(event.index, currentState.audioList);
    }
  }

  void _onUpdatePosition(UpdatePosition event, Emitter<BlocPlayerState> emit) {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      emit(currentState.copyWith(position: event.position));
    }
  }

  void _onUpdateDuration(UpdateDuration event, Emitter<BlocPlayerState> emit) {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      emit(currentState.copyWith(duration: event.duration));
    }
  }

  void _onUpdatePlayerState(
      UpdatePlayerState event,
      Emitter<BlocPlayerState> emit,
      ) {
    if (state is PlayerLoaded) {
      final currentState = state as PlayerLoaded;
      emit(currentState.copyWith(playerState: event.playerState));
    }
  }

  Future<void> _loadAndPlay(int index, List<AudioItem> audioList) async {
    await audioPlayer.stop();
    await audioPlayer.setSource(AssetSource(audioList[index].assetPath ?? ''));
    await Future.delayed(Duration(milliseconds: 100));
    await audioPlayer.resume();
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _stateSubscription?.cancel();
    _completeSubscription?.cancel();
    audioPlayer.dispose();
    return super.close();
  }
}