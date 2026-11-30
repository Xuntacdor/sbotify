import 'package:music_score/music_score.dart';
import 'package:test/test.dart';

const _fixture = '''
<?xml version="1.0" encoding="UTF-8"?>
<score-partwise version="4.0">
  <work><work-title>Test Piece</work-title></work>
  <identification><creator type="composer">A. Composer</creator></identification>
  <part-list>
    <score-part id="P1">
      <part-name>Piano</part-name>
      <score-instrument id="I1"><instrument-name>Acoustic Grand Piano</instrument-name></score-instrument>
      <midi-instrument id="I1"><midi-program>1</midi-program></midi-instrument>
    </score-part>
  </part-list>
  <part id="P1">
    <measure number="1">
      <attributes>
        <divisions>4</divisions>
        <key><fifths>1</fifths><mode>major</mode></key>
        <time><beats>4</beats><beat-type>4</beat-type></time>
      </attributes>
      <direction>
        <direction-type>
          <metronome><beat-unit>quarter</beat-unit><per-minute>90</per-minute></metronome>
        </direction-type>
      </direction>
      <note>
        <pitch><step>C</step><octave>4</octave></pitch>
        <duration>4</duration><voice>1</voice><type>quarter</type>
      </note>
      <note>
        <chord/>
        <pitch><step>E</step><octave>4</octave></pitch>
        <duration>4</duration><voice>1</voice><type>quarter</type>
      </note>
      <note>
        <chord/>
        <pitch><step>G</step><octave>4</octave></pitch>
        <duration>4</duration><voice>1</voice><type>quarter</type>
      </note>
      <note>
        <pitch><step>D</step><octave>4</octave></pitch>
        <duration>2</duration><voice>1</voice><type>eighth</type>
      </note>
      <note>
        <pitch><step>F</step><alter>1</alter><octave>4</octave></pitch>
        <duration>2</duration><voice>1</voice><type>eighth</type>
      </note>
      <note>
        <pitch><step>B</step><octave>4</octave></pitch>
        <duration>8</duration><tie type="start"/>
        <voice>1</voice><type>half</type>
        <notations><tied type="start"/></notations>
      </note>
    </measure>
    <measure number="2">
      <note>
        <pitch><step>B</step><octave>4</octave></pitch>
        <duration>8</duration><tie type="stop"/>
        <voice>1</voice><type>half</type>
        <notations><tied type="stop"/></notations>
      </note>
      <note>
        <grace/>
        <pitch><step>B</step><octave>4</octave></pitch>
        <voice>1</voice><type>eighth</type>
      </note>
      <note>
        <pitch><step>A</step><octave>4</octave></pitch>
        <duration>4</duration><voice>1</voice><type>quarter</type>
      </note>
      <note>
        <rest/>
        <duration>4</duration><voice>1</voice><type>quarter</type>
      </note>
      <backup><duration>16</duration></backup>
      <note>
        <pitch><step>G</step><octave>3</octave></pitch>
        <duration>16</duration><voice>2</voice><type>whole</type>
        <staff>2</staff>
      </note>
    </measure>
  </part>
</score-partwise>
''';

const _transposingFixture = '''
<?xml version="1.0" encoding="UTF-8"?>
<score-partwise version="4.0">
  <part-list>
    <score-part id="G1"><part-name>Guitar</part-name></score-part>
  </part-list>
  <part id="G1">
    <measure number="1">
      <attributes>
        <divisions>1</divisions>
        <transpose><chromatic>-12</chromatic></transpose>
      </attributes>
      <note>
        <pitch><step>E</step><octave>4</octave></pitch>
        <duration>1</duration><type>quarter</type>
      </note>
    </measure>
  </part>
</score-partwise>
''';

void main() {
  final parser = const MusicXmlScoreParser();
  final score = parser.parse(_fixture, sourcePath: 'test.musicxml');

  test('reads metadata, part info and tempo', () {
    expect(score.title, 'Test Piece');
    expect(score.composer, 'A. Composer');
    expect(score.tempo, 90);
    expect(score.timeSignature, const MusicTimeSignature(4, 4));
    expect(score.keySignature.fifths, 1);
    expect(score.parts, hasLength(1));
    expect(score.parts.single.name, 'Piano');
    expect(score.parts.single.instrument, 'Acoustic Grand Piano');
    expect(score.parts.single.midiProgram, 1);
    expect(score.format, ScoreFormat.musicXml);
    expect(score.sourcePath, 'test.musicxml');
  });

  test('computes absolute measure timing', () {
    final measures = score.parts.single.measures;
    expect(measures, hasLength(2));
    expect(measures[0].startBeat, 0);
    expect(measures[0].durationBeats, 4);
    expect(measures[1].startBeat, 4);
    expect(measures[1].durationBeats, 4);
    expect(score.totalBeats, 8);
  });

  test('groups chords and orders steps by onset', () {
    expect(
      score.steps.map((step) => step.midis).toList(),
      [
        [60, 64, 67],
        [62],
        [66],
        [71],
        [55],
        [69],
      ],
    );
    expect(score.steps.map((step) => step.startBeat).toList(), [
      0,
      1,
      1.5,
      2,
      4,
      6,
    ]);
    expect(score.steps[4].measureNumber, 2);
  });

  test('merges tied notes and keeps continuation for rendering', () {
    final b4 = score.steps[3].notes.single;
    expect(b4.midi, 71);
    expect(b4.durationBeats, 4);
    expect(b4.tieStart, isTrue);

    final measure2 = score.parts.single.measures[1];
    final continuation = measure2.notes.where((n) => n.isTieContinuation);
    expect(continuation, hasLength(1));
    expect(continuation.single.midi, 71);
    expect(continuation.single.durationBeats, 2);
  });

  test('keeps rests and grace notes out of the follower timeline', () {
    final allMeasureNotes = score.parts.single.measures
        .expand((m) => m.notes)
        .toList();
    expect(allMeasureNotes.where((n) => n.isRest), hasLength(1));
    expect(allMeasureNotes.where((n) => n.isGrace), hasLength(1));
    expect(score.steps.expand((s) => s.notes).where((n) => n.isGrace), isEmpty);
  });

  test('keeps voices and staves from backup moves', () {
    final voice2 = score.parts.single.measures[1].notes.where(
      (n) => n.voice == 2,
    );
    expect(voice2, hasLength(1));
    expect(voice2.single.midi, 55);
    expect(voice2.single.staff, 2);
    expect(voice2.single.startBeat, 4);
  });

  test('step lookup by part works with real XML part ids', () {
    expect(score.stepsForPart('P1'), hasLength(6));
    expect(score.stepsForPart('unknown'), isEmpty);
  });

  test('applies written-to-sounding transposition', () {
    final guitar = parser.parse(_transposingFixture);
    final note = guitar.steps.single.notes.single;
    expect(note.pitch!.midi, 64);
    expect(note.midi, 52);
    expect(note.isTransposed, isTrue);
    expect(guitar.hasTransposition, isTrue);
    expect(guitar.parts.single.transpositionSemitones, -12);
  });

  test('rejects non-MusicXML input', () {
    expect(
      () => parser.parse('<html><body/></html>'),
      throwsA(isA<FormatException>()),
    );
  });

  test('falls back to default tempo when missing', () {
    final plain = parser.parse('''
<score-partwise>
  <part-list><score-part id="P1"><part-name>P</part-name></score-part></part-list>
  <part id="P1"><measure number="1">
    <attributes><divisions>1</divisions></attributes>
    <note><pitch><step>C</step><octave>4</octave></pitch><duration>1</duration></note>
  </measure></part>
</score-partwise>''');
    expect(plain.tempo, 120);
    expect(plain.title, 'Untitled');
  });
}
