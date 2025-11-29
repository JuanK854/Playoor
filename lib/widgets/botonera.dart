import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class Botonera extends StatefulWidget {
  final Function() play, next, previous;
  final bool playing;
  final Duration position, duration;
  final double progressPorcent;
  final Color color;

  const Botonera({
    super.key,
    required this.play,
    required this.next,
    required this.previous,
    required this.playing,
    required this.position,
    required this.duration,
    required this.progressPorcent,
    required this.color,
  });

  @override
  State<Botonera> createState() => _BotoneraState();
}

class _BotoneraState extends State<Botonera> {
  String timeFormat(int seconds) {
    final int min = (seconds / 60).floor();
    final int res = seconds % 60;
    return "${min.toString().padLeft(2, '0')}:${res.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        final buttonSize = (screenW * 0.08).clamp(40.0, 60.0);
        final circleRadius = (screenW * 0.22).clamp(80.0, 120.0);

        return SizedBox(
          width: screenW * .85,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // Tiempo actual
              SizedBox(
                width: 50,
                child: Text(
                  timeFormat(widget.position.inSeconds),
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),

              // Indicador circular con controles
              Expanded(
                child: CircularPercentIndicator(
                  progressColor: widget.color,
                  backgroundColor: Colors.blueGrey,
                  circularStrokeCap: CircularStrokeCap.round,
                  arcType: ArcType.HALF,
                  radius: circleRadius,
                  lineWidth: 3,
                  percent: widget.progressPorcent,
                  center: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          IconButton(
                            iconSize: buttonSize * 0.8,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              widget.previous();
                            },
                            icon: const Icon(Icons.skip_previous_rounded),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.color,
                            ),
                            child: IconButton(
                              iconSize: buttonSize,
                              padding: const EdgeInsets.all(8),
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                widget.play();
                              },
                              icon: !widget.playing
                                  ? const Icon(Icons.play_arrow_rounded)
                                  : const Icon(Icons.pause),
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            iconSize: buttonSize * 0.8,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              widget.next();
                            },
                            icon: const Icon(Icons.skip_next_rounded),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Duración total
              SizedBox(
                width: 50,
                child: Text(
                  timeFormat(widget.duration.inSeconds),
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
