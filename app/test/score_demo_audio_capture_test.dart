import 'package:flutter_test/flutter_test.dart';
import 'package:music_score/music_score.dart';
import 'package:sbotify/src/features/practice/score_demo_audio_capture.dart';

MusicScore _shortScore({double tempo = 240}) {
  return MusicScore(
    title: 'Demo',
    tempo: tempo,
    parts: [
      ScorePart(
        id: 'P1',
        name: 'Piano',
        measures: [
          ScoreMeasure(
            index: 0,
            number: 1,
            startBeat: 0,
            durationBeats: 2,
            notes: [
              ScoreNote(
                id: 'n1',
                pitch: Pitch.fromMidi(60),
                startBeat: 0,
                durationBeats: 1,
                measureNumber: 1,
              ),
              ScoreNote(
                id: 'n2',
                pitch: Pitch.fromMidi(64),
                startBeat: 1,
                durationBeats: 1,
                measureNumber: 1,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

void main() {
  test('streams paced tones with increasing timestamps', () async {
    final capture = ScoreDemoAudioCapture(
      score: _shortScore(),
      sampleRate: 8000,
      chunkSize: 256,
      speed: 16,
    );
    await capture.initialize();

    final frames = await (await capture.start()).toList();

    expect(frames, isNotEmpty);
    expect(frames.length, greaterThan(2));
    for (var i = 1; i < frames.length; i++) {
      expect(
        frames[i].timestampUs,
        greaterThan(frames[i - 1].timestampUs),
        reason: 'frame timestamps must follow the audio timeline',
      );
      expect(frames[i].sampleRate, 8000);
    }
    expect(
      frames.any((frame) => frame.rms > 0),
      isTrue,
      reason: 'the demo should produce audible tones',
    );

    await capture.dispose();
  });

  test(
    'emits at least a short silent take for a score without notes',
    () async {
      final capture = ScoreDemoAudioCapture(
        score: MusicScore.empty(),
        sampleRate: 8000,
        chunkSize: 512,
        speed: 64,
      );
      await capture.initialize();

      final frames = await (await capture.start()).toList();

      expect(frames, isNotEmpty);
      expect(frames.every((frame) => frame.rms == 0), isTrue);

      await capture.dispose();
    },
  );
}
