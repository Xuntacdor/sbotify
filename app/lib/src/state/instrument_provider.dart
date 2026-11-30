import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pitch_detection/pitch_detection.dart';

/// Selected practice instrument, shared by the library, practice and settings
/// screens.
class InstrumentController extends Notifier<InstrumentProfile> {
  @override
  InstrumentProfile build() => InstrumentProfiles.piano;

  void select(String id) {
    final profile = InstrumentProfiles.byId(id);
    if (profile != null && profile != state) state = profile;
  }

  void setProfile(InstrumentProfile profile) => state = profile;
}

final instrumentProvider =
    NotifierProvider<InstrumentController, InstrumentProfile>(
      InstrumentController.new,
    );
