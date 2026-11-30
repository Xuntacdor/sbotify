/// Turns frame-level pitch candidates into note on/off events.
library;

import 'dart:math' as math;

import 'detected_note.dart';
import 'instrument_profile.dart';
import 'pitch_candidate.dart';

class _TrackedNote {
  _TrackedNote({
    required this.midi,
    required this.onsetTimestampUs,
    required PitchCandidate firstCandidate,
  }) : lastSeenTimestampUs = onsetTimestampUs,
       amplitude = firstCandidate.amplitude,
       confidence = firstCandidate.confidence;

  final int midi;
  final int onsetTimestampUs;
  int lastSeenTimestampUs;
  double amplitude;
  double confidence;
  bool confirmed = false;

  DetectedNote toDetectedNote({int? offsetTimestampUs}) => DetectedNote(
    midi: midi,
    velocity: (amplitude.clamp(0.0, 1.0) * 127).round().clamp(1, 127),
    onsetTimestampUs: onsetTimestampUs,
    releaseTimestampUs: lastSeenTimestampUs,
    offsetTimestampUs: offsetTimestampUs,
    confidence: confidence,
  );
}

/// Applies hysteresis and debounce to raw [PitchCandidate]s.
///
/// A note is reported as `on` only after it has been present for
/// [onsetDebounceUs], which suppresses single-frame spectral glitches. It is
/// reported as `off` once it has been absent for [releaseGraceUs], which avoids
/// flicker from vibrato and frame drops.
class NoteEventTracker {
  NoteEventTracker({
    required this.profile,
    this.onsetDebounceUs = 30000,
    this.releaseGraceUs = 120000,
  });

  final InstrumentProfile profile;
  final int onsetDebounceUs;
  final int releaseGraceUs;

  final Map<int, _TrackedNote> _active = <int, _TrackedNote>{};

  /// MIDI notes currently considered held.
  List<int> get activeMidi => _active.keys.toList()..sort();

  int get activeNoteCount => _active.length;

  /// Feeds one frame of candidates and returns the resulting events.
  List<NoteEvent> addCandidates(
    List<PitchCandidate> candidates,
    int timestampUs,
  ) {
    final events = <NoteEvent>[];
    final present = <int>{};

    for (final candidate in candidates) {
      if (candidate.confidence < profile.confidenceThreshold) continue;
      if (candidate.amplitude < profile.minAmplitude) continue;
      if (candidate.midi < profile.minMidi || candidate.midi > profile.maxMidi) {
        continue;
      }
      present.add(candidate.midi);

      final tracked = _active[candidate.midi];
      if (tracked == null) {
        final note = _TrackedNote(
          midi: candidate.midi,
          onsetTimestampUs: timestampUs,
          firstCandidate: candidate,
        );
        _active[candidate.midi] = note;
        if (onsetDebounceUs <= 0) {
          note.confirmed = true;
          events.add(
            NoteEvent(
              type: NoteEventType.on,
              note: note.toDetectedNote(),
              timestampUs: timestampUs,
            ),
          );
        }
        continue;
      }

      tracked.lastSeenTimestampUs = timestampUs;
      tracked.amplitude = tracked.amplitude * 0.7 + candidate.amplitude * 0.3;
      tracked.confidence =
          tracked.confidence * 0.7 + candidate.confidence * 0.3;
      if (!tracked.confirmed &&
          timestampUs - tracked.onsetTimestampUs >= onsetDebounceUs) {
        tracked.confirmed = true;
        events.add(
          NoteEvent(
            type: NoteEventType.on,
            note: tracked.toDetectedNote(),
            timestampUs: timestampUs,
          ),
        );
      }
    }

    final released = <int>[];
    for (final entry in _active.entries) {
      if (present.contains(entry.key)) continue;
      final tracked = entry.value;
      final silenceUs = timestampUs - tracked.lastSeenTimestampUs;
      if (silenceUs < releaseGraceUs) continue;
      released.add(entry.key);
      if (!tracked.confirmed) continue;
      events.add(
        NoteEvent(
          type: NoteEventType.off,
          note: tracked.toDetectedNote(offsetTimestampUs: timestampUs),
          timestampUs: timestampUs,
        ),
      );
    }
    for (final midi in released) {
      _active.remove(midi);
    }

    events.sort((a, b) => a.timestampUs.compareTo(b.timestampUs));
    return events;
  }

  /// Releases every held note, for example when capture stops.
  List<NoteEvent> finish(int timestampUs) => addCandidates(
    const <PitchCandidate>[],
    timestampUs + math.max(releaseGraceUs, 1),
  );

  /// Notes currently held, including ones not yet confirmed.
  List<DetectedNote> get activeNotes =>
      _active.values.map((note) => note.toDetectedNote()).toList();

  void reset() => _active.clear();
}
