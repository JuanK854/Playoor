import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/bloc/settings_bloc.dart';
import 'package:playoor/bloc/settings_event.dart';
import 'package:playoor/bloc/settings_state.dart';

class AudioSettingsSheet extends StatelessWidget {
  final Duration position;
  final Duration duration;
  final PlayerState? state;

  const AudioSettingsSheet({
    super.key,
    required this.position,
    required this.duration,
    required this.state,
  });

  String format(Duration d) {
    final min = d.inMinutes.toString().padLeft(2, '0');
    final sec = (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$min:$sec";
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settingsState) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xff1e1e2c),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                const Text(
                  "Configuración de Audio",
                  style: TextStyle(
                    fontFamily: 'DMSerif',
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Volumen",
                      style: TextStyle(
                        fontFamily: 'DMSerif',
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "${(settingsState.volume * 100).round()}%",
                      style: const TextStyle(
                        fontFamily: 'DMSerif',
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: settingsState.volume,
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(ChangeVolume(value));
                  },
                  min: 0.0,
                  max: 1.0,
                  activeColor: const Color(0xffda1cd2),
                  inactiveColor: Colors.white24,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Velocidad de Reproducción",
                  style: TextStyle(fontFamily: 'DMSerif', color: Colors.white),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0].map((rate) {
                    return ChoiceChip(
                      label: Text(
                        "${rate}x",
                        style: const TextStyle(
                          fontFamily: 'DMSerif',
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      selected: settingsState.speed == rate,
                      onSelected: (_) {
                        context.read<SettingsBloc>().add(ChangeSpeed(rate));
                      },
                      selectedColor: const Color(0xffda1cd2),
                      backgroundColor: Colors.white24,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Información del Audio",
                  style: TextStyle(fontFamily: 'DMSerif', color: Colors.white),
                ),
                const SizedBox(height: 10),
                _infoRow(
                  "Estado",
                  state == PlayerState.playing ? "Reproduciendo" : "Pausado",
                ),
                _infoRow("Duración", format(duration)),
                _infoRow("Posición", format(position)),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$label:",
            style: const TextStyle(
              fontFamily: 'DMSerif',
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'DMSerif',
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
