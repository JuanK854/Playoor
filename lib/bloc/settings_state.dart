import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final double volume;
  final double speed;

  const SettingsState({required this.volume, required this.speed});

  SettingsState copyWith({double? volume, double? speed}) {
    return SettingsState(
      volume: volume ?? this.volume,
      speed: speed ?? this.speed,
    );
  }

  @override
  List<Object?> get props => [volume, speed];
}
