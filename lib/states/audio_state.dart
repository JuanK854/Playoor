part of '../bloc/audio_bloc.dart';

@immutable
sealed class AudioState extends Equatable
{
  @override
  List<Object?> get props => [];
}

final class AudioInitial extends AudioState
{
  @override
  List<Object?> get props => [];
}

final class AudioLoading extends AudioState
{
  @override
  List<Object?> get props => [];
}

final class AudioLoaded extends AudioState
{
  final List<AudioItem>? audios;
  bool? order = true;

  AudioLoaded({this.audios, this.order});

  @override
  List<Object?> get props => [audios, order];

  AudioLoaded copyWith({List<AudioItem>? audios, bool? order}) {
    return AudioLoaded
      (
        audios: audios ?? this.audios,
        order: order ?? this.order
    );
  }
}

final class AudioError extends AudioState
{
  final String? message;

  AudioError(this.message);

  @override
  List<Object?> get props => [message];
}