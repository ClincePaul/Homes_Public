// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';

// void showAudioPlayerDialog(BuildContext context, String audioUrl) {

//   final AudioPlayer audioPlayer = AudioPlayer();

//   showDialog(
//     context: context,
//     builder: (context) {
//       bool isPlaying = false;

//       return StatefulBuilder(
//         builder: (context, setState) {

//           return Dialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Container(
//               height: 300,
//               width: 400,
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [

//                   Text(
//                     "Audio Player",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   IconButton(
//                     iconSize: 55,
//                     color: Colors.deepPurple,
//                     icon: Icon(
//                       isPlaying
//                           ? Icons.pause_circle
//                           : Icons.play_circle,
//                     ),
//                     onPressed: () async {
//                       print('audio url si  = ${audioUrl}');

//                       if (isPlaying) {
//                         await audioPlayer.pause();

//                         setState(() {
//                           isPlaying = false;
//                         });

//                       } else {

//                         await audioPlayer.play(
//                           UrlSource('http://192.168.1.161:9090/file/getFile/audio/30072026_104107795audio_1785388259585.aac'),
//                         );

//                         setState(() {
//                           isPlaying = true;
//                         });
//                       }
//                     },
//                   ),

//                   const SizedBox(height: 10),

//                   Text(
//                     isPlaying ? "Playing..." : "Paused",
//                     style: const TextStyle(
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       );
//     },
//   ).then((_) {
//     audioPlayer.dispose();
//   });
// }

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';

class CustomAudioPlayer extends StatefulWidget {
  final String audioUrl;

  const CustomAudioPlayer({
    super.key,
    required this.audioUrl,
  });

  @override
  State<CustomAudioPlayer> createState() => _CustomAudioPlayerState();
}

class _CustomAudioPlayerState extends State<CustomAudioPlayer> {
  final AudioPlayer _player = AudioPlayer();

  bool isPlaying = false;

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  double speed = 1.0;

  @override
  void initState() {
    super.initState();

    _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });

    _player.onDurationChanged.listen((value) {
      if (!mounted) return;

      setState(() {
        duration = value;
      });
    });

    _player.onPositionChanged.listen((value) {
      if (!mounted) return;

      setState(() {
        position = value;
      });
    });

    _player.onPlayerComplete.listen((_) {
      setState(() {
        position = Duration.zero;
        isPlaying = false;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        togglePlay();
      }
    });
  }

  // Future<void> togglePlay() async {
  //   if (!mounted) return;
  //   if (isPlaying) {
  //     await _player.pause();
  //   } else {
  //     if (position == Duration.zero) {
  //       await _player.play(
  //         UrlSource(widget.audioUrl),
  //       );

  //       // Apply selected speed after loading
  //       await _player.setPlaybackRate(speed);
  //     } else {
  //       await _player.resume();

  //       // Ensure speed is maintained after resume
  //       await _player.setPlaybackRate(speed);
  //     }
  //   }
  // }

  Future<void> togglePlay() async {
    try {
      if (isPlaying) {
        await _player.pause();
        return;
      }

      if (position == Duration.zero) {
        await _player.play(
          UrlSource(widget.audioUrl),
        );

        if (!mounted) return;

        // Apply speed after audio source is loaded
        await _player.setPlaybackRate(speed);
      } else {
        await _player.resume();

        if (!mounted) return;

        await _player.setPlaybackRate(speed);
      }
    } catch (e) {
      debugPrint("Audio play error: $e");
    }
  }

  Future<void> changeSpeed() async {
    if (speed == 1.0) {
      speed = 1.5;
    } else if (speed == 1.5) {
      speed = 2.0;
    } else {
      speed = 1.0;
    }

    await _player.setPlaybackRate(speed);

    setState(() {});
  }

  String formatTime(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');

    return "${two(d.inMinutes)}:${two(d.inSeconds.remainder(60))}";
  }

  // @override
  // void dispose() {
  //   _player.dispose();

  //   super.dispose();
  // }

  @override
  void dispose() {
    _player.stop();
    _player.dispose();
    super.dispose();
  }

  Future<void> seekForward() async {
    Duration newPosition = position + const Duration(seconds: 5);

    if (newPosition > duration) {
      newPosition = duration;
    }

    await _player.seek(newPosition);
  }

  Future<void> seekBackward() async {
    Duration newPosition = position - const Duration(seconds: 5);

    if (newPosition.isNegative) {
      newPosition = Duration.zero;
    }

    await _player.seek(newPosition);
  }

  @override
  Widget build(BuildContext context) {
    return EscBackHandler(
      onBackPressed: () async {
        await _player.stop();
        if (context.mounted) {
          Navigator.pop(context);
        }
      },
      child: 
      SlideUpDialog(
        height: 200,
        width: 420,
        cancelFunction: () async {
          await _player.stop();
          if (context.mounted) {
            Navigator.pop(context);
          }
        },
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              "Audio",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                InkWell(
                  onTap: togglePlay,
                  child: Container(
                    height: 55,
                    width: 55,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.green,
                    ),
                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    children: [
                      // waveform style
                      SizedBox(
                        height: 35,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(
                            25,
                            (index) {
                              bool played = index <
                                  ((position.inMilliseconds /
                                              (duration.inMilliseconds == 0
                                                  ? 1
                                                  : duration.inMilliseconds)) *
                                          25)
                                      .floor();

                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: 3,
                                height: 8 + (index % 5) * 5,
                                decoration: BoxDecoration(
                                  color: played
                                      ? Colors.green
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            formatTime(position),
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            formatTime(duration),
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 28,
                icon: Icon(
                  Icons.replay_5,
                  color: Colors.grey.shade700,
                ),
                onPressed: seekBackward,
              ),
              IconButton(
                iconSize: 28,
                icon: Icon(
                  Icons.forward_5,
                  color: Colors.grey.shade700,
                ),
                onPressed: seekForward,
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.speed),
                onPressed: changeSpeed,
              ),
              Text(
                "${speed}x",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
   
    );
  }
}
