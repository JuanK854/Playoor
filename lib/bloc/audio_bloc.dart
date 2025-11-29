import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/model/audio_item.dart';
import 'package:playoor/services/database_helper.dart';
part '../events/audio_event.dart';
part '../states/audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState>
{
  final DatabaseHelper? databaseHelper;

  AudioBloc(this.databaseHelper)
      : super(AudioInitial())
  {
    on<ReadAudio>(loadAudios);
    on<CreateAudio>(createAudios);
    on<DeleteAudio>(deleteAudios);
    on<UpdateAudio>(updateAudios);
  }

  Future<void> loadAudios(ReadAudio event , Emitter<AudioState> state) async
  {
    emit(AudioLoading());
    try
    {
      await databaseHelper?.initializeDefaultData();
      final query = await databaseHelper?.read();
      emit(AudioLoaded(audios: query,order: true));
    }
    catch (e)
    {
      emit(AudioError("Error: Base de datos no disponible"));
    }
  }

  Future<void> createAudios(CreateAudio event, Emitter<AudioState> state) async
  {
    try
    {
      await databaseHelper?.create(event.audio!);
      final query = await databaseHelper?.read();
      emit(AudioLoaded(audios: query,order: true));
    }
    catch (e)
    {
      emit(AudioError("Error: Datos no guardados"));
      add(ReadAudio());
    }
  }

  Future<void> deleteAudios(DeleteAudio event, Emitter<AudioState> state) async
  {
    try
    {
      await databaseHelper?.delete(event.id!);
      final query = await databaseHelper?.read();
      emit(AudioLoaded(audios: query,order: true));
    }
    catch (e)
    {
      emit(AudioError("Error: Datos no borrados"));
      add(ReadAudio());
    }
  }

  Future<void> updateAudios(UpdateAudio event, Emitter<AudioState> state) async
  {
    try
    {
      await databaseHelper?.update(event.audio!);
      final query = await databaseHelper?.read();
      emit(AudioLoaded(audios: query,order: true));
    }
    catch (e)
    {
      emit(AudioError("Error: Datos no actualizados"));
      add(ReadAudio());
    }
  }
}