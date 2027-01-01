import 'package:axel_beatss/services/axel_beatss_player.dart';
import 'package:bloc/bloc.dart';
import 'package:rxdart/rxdart.dart';
part 'axel_beatss_player_state.dart';

class AxeLBeatssPlayerCubit extends Cubit<AxeLBeatssPlayerState> {
  final AxeLBeatssMusicPlayer axel_beatssPlayer;
  late ValueStream<ProgressBarStreams> progressStreams;

  AxeLBeatssPlayerCubit(this.axel_beatssPlayer)
      : super(AxeLBeatssPlayerState(isReady: true)) {
    axel_beatssPlayer.syncPublicState();
    _setupProgressStreams();
  }

  void switchShowLyrics({bool? value}) {
    emit(AxeLBeatssPlayerState(
        isReady: true, showLyrics: value ?? !state.showLyrics));
  }

  void _setupProgressStreams() {
    progressStreams = Rx.combineLatest4(
      Rx.defer(() => axel_beatssPlayer.engine.positionStream, reusable: true),
      Rx.defer(() => axel_beatssPlayer.engine.durationStream, reusable: true),
      Rx.defer(() => axel_beatssPlayer.engine.bufferedStream, reusable: true),
      Rx.defer(() => axel_beatssPlayer.engine.playingStream, reusable: true),
      (Duration position, Duration duration, Duration buffered, bool playing) =>
          ProgressBarStreams(
        position: position,
        duration: duration,
        buffered: buffered,
        isPlaying: playing,
      ),
    ).shareValueSeeded(
      ProgressBarStreams(
        position: Duration.zero,
        duration: Duration.zero,
        buffered: Duration.zero,
        isPlaying: false,
      ),
    );
  }

  @override
  Future<void> close() {
    return super.close();
  }
}