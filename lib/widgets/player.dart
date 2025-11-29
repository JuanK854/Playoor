import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/bloc/player_bloc.dart';
import 'package:playoor/bloc/player_event.dart';
import 'package:playoor/bloc/player_state.dart';
import 'package:playoor/widgets/progress_slider.dart';
import 'package:playoor/widgets/swiper.dart';
import 'package:playoor/widgets/audio_setting_sheet.dart';
import '../model/audio_item.dart';
import 'artist.dart';
import 'botonera.dart';

class Player extends StatefulWidget {
  const Player({super.key});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  final List<AudioItem> audioList = [
    AudioItem("thegrefg.mp3", "Victory", "The Grefg", "assets/thegrefg.jpg"),
    AudioItem("gigachad.mp3", "GigaChad", "Mayelo", "assets/ismamado.png"),
    AudioItem("seventh.mp3", "Tite", "War Y Donga", "assets/spiderman.jfif"),
    AudioItem(
      "coral_chorus.mp3",
      "Choral chorus",
      "Fortnite",
      "assets/coral_chorus.jpg",
    ),
    AudioItem("bbshark.mp3", "Baby Shark", "Megadeth", "assets/bbshark.jpg"),
    AudioItem(
      "perrochino.mp3",
      "Montañas de oro y plata",
      "Chinese Dog",
      "assets/chinesedog.gif",
    ),
    AudioItem(
      "mamberroi.mp3",
      "In my feelings",
      "Mamberroi",
      "assets/mamberroi.png",
    ),
    AudioItem("repo.mp3", "Ascension", "Peak", "assets/repo.jpg"),
  ];

  PageController? pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController(viewportFraction: .8);
    context.read<PlayerBloc>().add(
      InitializePlayer(
        audioList: audioList,
        initialColor: const Color(0xffda1cd2),
      ),
    );
  }

  @override
  void dispose() {
    pageController?.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PlayerBloc, BlocPlayerState>(
      listener: (context, state) {
        if (state is PlayerLoaded && state.shouldAnimateSwiper) {
          _animateToPage(state.currentIndex);
        }
      },
      builder: (context, state) {
        if (state is! PlayerLoaded) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          drawer: _buildDrawer(state),
          appBar: AppBar(
            backgroundColor: const Color(0xff21176e),
            elevation: 0,
            leading: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () => _showSettingsSheet(context, state),
              ),
            ],
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxH = constraints.maxHeight;
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: maxH),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: maxH * 0.40,
                          child: Swiper(
                            pageController: pageController!,
                            audioList: state.audioList,
                            currentIndex: state.currentIndex,
                            onpageChange: (index) {
                              context.read<PlayerBloc>().add(
                                ChangeAudioIndex(index),
                              );
                            },
                            color: state.wormColor,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 16.0,
                          ),
                          child: Artist(
                            artist: state.currentAudio.artist,
                            name: state.currentAudio.title,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ProgressSlider(
                            position: state.position,
                            duration: state.duration,
                            seek: (position) {
                              context.read<PlayerBloc>().add(
                                SeekAudio(position),
                              );
                            },
                            color: state.wormColor,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Botonera(
                            play: () {
                              context.read<PlayerBloc>().add(
                                const PlayPauseAudio(),
                              );
                            },
                            next: () {
                              context.read<PlayerBloc>().add(const NextAudio());
                              _animateToPage(state.currentIndex + 1);
                            },
                            previous: () {
                              context.read<PlayerBloc>().add(
                                const PreviousAudio(),
                              );
                              _animateToPage(state.currentIndex - 1);
                            },
                            playing: state.isPlaying,
                            position: state.position,
                            duration: state.duration,
                            progressPorcent: state.progressPercent,
                            color: state.wormColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildDrawer(PlayerLoaded state) {
    return Drawer(
      backgroundColor: const Color(0xff21176e),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.white24,
              child: ClipOval(
                child: Image.asset(
                  "assets/cazador.jfif",
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.white,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              "Elías",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontFamily: 'DMSerif',
              ),
            ),
            const SizedBox(height: 20),

            Column(
              children: [
                const Text(
                  "Reproduciendo ahora:",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontFamily: 'DMSerif',
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.currentAudio.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'DMSerif',
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  state.currentAudio.artist,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                    fontFamily: 'DMSerif',
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  "${_formatDuration(state.position)} / ${_formatDuration(state.duration)}",
                  style: TextStyle(
                    color: state.wormColor,
                    fontSize: 13,
                    fontFamily: 'DMSerif',
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),

            const SizedBox(height: 30),

            _drawerItem(
              state.isPlaying ? "Pausar" : "Reproducir",
              state.isPlaying ? Icons.pause : Icons.play_arrow,
              () {
                context.read<PlayerBloc>().add(const PlayPauseAudio());
              },
            ),

            _drawerItem("Next", Icons.skip_next, () {
              context.read<PlayerBloc>().add(const NextAudio());
              _animateToPage(state.currentIndex + 1);
            }),

            _drawerItem("Previous", Icons.skip_previous, () {
              context.read<PlayerBloc>().add(const PreviousAudio());
              _animateToPage(state.currentIndex - 1);
            }),

            const SizedBox(height: 20),

            _drawerItem("Ajustes", Icons.settings, () {
              Navigator.pop(context);
              _showSettingsSheet(context, state);
            }),

            _drawerItem("Salir", Icons.exit_to_app, () {
              Navigator.pop(context);
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else {
                exit(0);
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(String label, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontFamily: 'DMSerif',
        ),
      ),
      onTap: onTap,
    );
  }

  void _showSettingsSheet(BuildContext context, PlayerLoaded state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xff1e1e2c),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (_) => AudioSettingsSheet(
        position: state.position,
        duration: state.duration,
        state: state.playerState,
      ),
    );
  }

  void _animateToPage(int index) {
    final adjustedIndex = index % audioList.length;
    pageController?.animateToPage(
      adjustedIndex < 0 ? audioList.length - 1 : adjustedIndex,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}
