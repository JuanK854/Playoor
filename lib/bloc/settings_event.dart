import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class ChangeVolume extends SettingsEvent {
  final double volume;

  const ChangeVolume(this.volume);

  @override
  List<Object?> get props => [volume];
}

class ChangeSpeed extends SettingsEvent {
  final double speed;

  const ChangeSpeed(this.speed);

  @override
  List<Object?> get props => [speed];
}
