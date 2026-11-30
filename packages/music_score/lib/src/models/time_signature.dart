/// Time signature and key signature value objects.
library;

/// Musical time signature expressed as written, e.g. 4/4 or 6/8.
class MusicTimeSignature {
  const MusicTimeSignature(this.numerator, this.denominator);

  static const common = MusicTimeSignature(4, 4);

  final int numerator;
  final int denominator;

  /// Length of one beat in quarter notes (4/4 → 1.0, 6/8 → 0.5).
  double get beatLengthInQuarterNotes => 4.0 / denominator;

  /// Length of a full measure in quarter notes.
  double get measureLengthInQuarterNotes =>
      numerator * beatLengthInQuarterNotes;

  @override
  bool operator ==(Object other) =>
      other is MusicTimeSignature &&
      other.numerator == numerator &&
      other.denominator == denominator;

  @override
  int get hashCode => Object.hash(numerator, denominator);

  @override
  String toString() => '$numerator/$denominator';
}

/// Key signature expressed as the number of sharps (positive) or flats
/// (negative) on the circle of fifths.
class KeySignature {
  const KeySignature({this.fifths = 0, this.mode = 'major'});

  static const cMajor = KeySignature();

  /// −7 … +7; positive values are sharps.
  final int fifths;
  final String mode;

  bool get isMinor => mode.toLowerCase() == 'minor';

  /// Tonic name of the key, e.g. `G` for one sharp.
  String get tonicName {
    const majorTonics = <int, String>{
      -7: 'C♭',
      -6: 'G♭',
      -5: 'D♭',
      -4: 'A♭',
      -3: 'E♭',
      -2: 'B♭',
      -1: 'F',
      0: 'C',
      1: 'G',
      2: 'D',
      3: 'A',
      4: 'E',
      5: 'B',
      6: 'F♯',
      7: 'C♯',
    };
    const minorTonics = <int, String>{
      -7: 'A♭',
      -6: 'E♭',
      -5: 'B♭',
      -4: 'F',
      -3: 'C',
      -2: 'G',
      -1: 'D',
      0: 'A',
      1: 'E',
      2: 'B',
      3: 'F♯',
      4: 'C♯',
      5: 'G♯',
      6: 'D♯',
      7: 'A♯',
    };
    final clamped = fifths.clamp(-7, 7);
    final table = isMinor ? minorTonics : majorTonics;
    return table[clamped]!;
  }

  @override
  bool operator ==(Object other) =>
      other is KeySignature && other.fifths == fifths && other.mode == mode;

  @override
  int get hashCode => Object.hash(fifths, mode);

  @override
  String toString() => '$tonicName ${isMinor ? 'minor' : 'major'}';
}

/// Notation glyph of a note, used by the renderer.
enum NoteValue {
  breve('𝄢', 8.0),
  whole('𝅝', 4.0),
  half('𝅗𝅥', 2.0),
  quarter('𝅘𝅥', 1.0),
  eighth('𝅘𝅥𝅮', 0.5),
  sixteenth('𝅘𝅥𝅯', 0.25),
  thirtySecond('𝅘𝅥𝅰', 0.125),
  sixtyFourth('𝅘𝅥𝅱', 0.0625),
  unknown('?', 0.0);

  const NoteValue(this.glyph, this.quarterNotes);

  final String glyph;

  /// Nominal length in quarter notes, before dots and tuplets.
  final double quarterNotes;

  static NoteValue fromMusicXml(String value) => switch (value) {
    'breve' => breve,
    'whole' => whole,
    'half' => half,
    'quarter' => quarter,
    'eighth' => eighth,
    '16th' => sixteenth,
    '32nd' => thirtySecond,
    '64th' => sixtyFourth,
    _ => unknown,
  };

  /// Picks the closest plain note value for a duration in quarter notes.
  static NoteValue fromDuration(double quarterNotes) {
    if (quarterNotes <= 0) return unknown;
    var best = unknown;
    var bestDistance = double.infinity;
    for (final value in NoteValue.values) {
      if (value == unknown) continue;
      final distance = (value.quarterNotes - quarterNotes).abs();
      if (distance < bestDistance) {
        best = value;
        bestDistance = distance;
      }
    }
    return best;
  }
}
