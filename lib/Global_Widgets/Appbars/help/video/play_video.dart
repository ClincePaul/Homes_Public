import 'dart:async';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:video_player/video_player.dart';

class DashboardHelpVideoPlayer extends StatefulWidget {
  final LoginModel user;
  final String videoUrl;

  const DashboardHelpVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.user,
  });

  @override
  State<DashboardHelpVideoPlayer> createState() =>
      _DashboardHelpVideoPlayerState();
}

class _DashboardHelpVideoPlayerState extends State<DashboardHelpVideoPlayer> {
  late VideoPlayerController _controller;

  bool _showControls = true;
  double _playbackSpeed = 1.0;
  Timer? _hideTimer;
  double _volume = 1.0;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    )..initialize().then((_) {
        setState(() {});
        _controller.play();
        _startHideTimer();
      });

    _controller.addListener(() {
      if (!mounted) return;

      final value = _controller.value;

      // Show controls when video reaches the end
      if (value.isInitialized &&
          value.position >= value.duration &&
          !value.isPlaying) {
        setState(() {
          _showControls = true;
        });
      }

      setState(() {});
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(
      const Duration(seconds: 3),
      () {
        if (mounted && _controller.value.isPlaying) {
          setState(() {
            _showControls = false;
          });
        }
      },
    );
  }

  void _changeVolume(double value) {
    setState(() {
      _volume = value;
    });

    _controller.setVolume(value);
  }

  Future<void> _seekForward() async {
    final position = _controller.value.position;
    await _controller.seekTo(
      position + const Duration(seconds: 10),
    );
  }

  Future<void> _seekBackward() async {
    final position = _controller.value.position;
    Duration target = position - const Duration(seconds: 10);
    if (target.isNegative) {
      target = Duration.zero;
    }
    await _controller.seekTo(target);
  }

  void _togglePlay() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
      _startHideTimer();
    }
    setState(() {});
  }

  void _changeSpeed(double speed) {
    setState(() {
      _playbackSpeed = speed;
    });
    _controller.setPlaybackSpeed(speed);
  }

  String formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inMinutes)}:${two(d.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return EscBackHandler(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.username ?? '',
          showActions: true,
          showbaseButton: true,
          showBackButton: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: _controller.value.isInitialized
                ? GestureDetector(
                    onTap: () {
                      setState(() {
                        _showControls = !_showControls;
                      });
                      if (_showControls) {
                        _startHideTimer();
                      }
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: VideoPlayer(
                            _controller,
                          ),
                        ),

                        AnimatedOpacity(
                          opacity: _showControls ? 1 : 0,
                          duration: const Duration(milliseconds: 300),
                          child: IgnorePointer(
                            ignoring: !_showControls,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _centerButton(
                                  icon: Icons.replay_10,
                                  onTap: _seekBackward,
                                ),
                                const SizedBox(width: 18),
                                Container(
                                  height: 58,
                                  width: 58,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black.withOpacity(.45),
                                  ),
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    iconSize: 44,
                                    color: Colors.white,
                                    icon: Icon(
                                      _controller.value.isPlaying
                                          ? Icons.pause_circle_filled
                                          : Icons.play_circle_fill,
                                    ),
                                    onPressed: _togglePlay,
                                  ),
                                ),
                                const SizedBox(width: 18),
                                _centerButton(
                                  icon: Icons.forward_10,
                                  onTap: _seekForward,
                                ),
                              ],
                            ),
                          ),
                        ),

                        // BOTTOM CONTROLS

                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: AnimatedOpacity(
                            opacity: _showControls ? 1 : 0,
                            duration: const Duration(milliseconds: 300),
                            child: IgnorePointer(
                              ignoring: !_showControls,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(.85),
                                    ],
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    MouseRegion(
                                      cursor: SystemMouseCursors.click,
                                      child: VideoProgressIndicator(
                                        _controller,
                                        allowScrubbing: true,
                                        padding: const EdgeInsets.only(
                                          top: 8,
                                        ),
                                        colors: const VideoProgressColors(
                                          playedColor: Colors.blue,
                                          bufferedColor: Colors.white54,
                                          backgroundColor: Colors.white24,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "${formatDuration(
                                            _controller.value.position,
                                          )} / ${formatDuration(
                                            _controller.value.duration,
                                          )}",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const Spacer(),

                                        IconButton(
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: Icon(
                                            _volume == 0
                                                ? Icons.volume_off
                                                : _volume < 0.5
                                                    ? Icons.volume_down
                                                    : Icons.volume_up,
                                            color: Colors.white,
                                            size: 22,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              if (_volume == 0) {
                                                _volume = 1.0;
                                              } else {
                                                _volume = 0;
                                              }

                                              _controller.setVolume(_volume);
                                            });
                                          },
                                        ),

                                        // Volume slider
                                        AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          width: 90,
                                          child: SliderTheme(
                                            data: SliderTheme.of(context)
                                                .copyWith(
                                              trackHeight: 3,
                                              thumbShape:
                                                  const RoundSliderThumbShape(
                                                enabledThumbRadius: 6,
                                              ),
                                              overlayShape:
                                                  const RoundSliderOverlayShape(
                                                overlayRadius: 10,
                                              ),
                                              activeTrackColor: Colors.white,
                                              inactiveTrackColor:
                                                  Colors.white30,
                                              thumbColor: Colors.white,
                                            ),
                                            child: Slider(
                                              min: 0,
                                              max: 1,
                                              value: _volume,
                                              onChanged: _changeVolume,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 12),
                                        PopupMenuButton<double>(
                                          padding: EdgeInsets.zero,
                                          color: Colors.black87,
                                          icon: Row(
                                            children: [
                                              const Icon(
                                                Icons.speed,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                "${_playbackSpeed}x",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                          onSelected: _changeSpeed,
                                          itemBuilder: (context) => [
                                            0.5,
                                            0.75,
                                            1.0,
                                            1.25,
                                            1.5,
                                            2.0,
                                          ]
                                              .map(
                                                (speed) =>
                                                    PopupMenuItem<double>(
                                                  value: speed,
                                                  child: Text(
                                                    "${speed}x",
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const CircularProgressIndicator(
                    color: Colors.white,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _centerButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: onTap,
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withOpacity(.45),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
