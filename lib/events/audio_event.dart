part of '../bloc/audio_bloc.dart';

@immutable
abstract class AudioEvent extends Equatable
{
  const AudioEvent();
  @override
  List<Object?> get props => [];
}

class CreateAudio extends AudioEvent
{
  final AudioItem? audio;
  const CreateAudio(this.audio);
  @override
  List<Object?> get props => [audio];
}

class ReadAudio extends AudioEvent
{
  final AudioItem? audio;

  const ReadAudio({this.audio});

  @override
  List<Object?> get props => [audio];
}

class UpdateAudio extends AudioEvent
{
  final AudioItem? audio;

  const UpdateAudio(this.audio);

  @override
  List<Object?> get props => [audio];
}

class DeleteAudio extends AudioEvent
{
  final int? id;

  const DeleteAudio(this.id);

  @override
  List<Object?> get props => [id];
}