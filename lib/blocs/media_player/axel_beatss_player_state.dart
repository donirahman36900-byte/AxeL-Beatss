part of 'axel_beatss_player_cubit.dart';

class AxeLBeatssPlayerState {
  bool isReady;
  bool showLyrics;
  AxeLBeatssPlayerState({required this.isReady, this.showLyrics = false});
}

final class AxeLBeatssPlayerInitial extends AxeLBeatssPlayerState {
  AxeLBeatssPlayerInitial() : super(isReady: false);
}

class ProgressBarStreams {
  final Duration position;
  final Duration duration;
  final Duration buffered;
  final bool isPlaying;
  ProgressBarStreams({
    required this.position,
    required this.duration,
    required this.buffered,
    required this.isPlaying,
  });
}