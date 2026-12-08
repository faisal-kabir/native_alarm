import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/utils/load_status.dart';
import '../../../../core/utils/text_utils.dart';
import '../../../goal_topic/domain/entities/goal_topic.dart';
import '../../../goal_topic/domain/goal_topic_search.dart';
import '../../../onboarding/domain/entities/purpose_text.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../../reasons/domain/entities/reason_draft.dart';
import '../../../sound/domain/entities/sound_type.dart';
import '../../../voice/domain/entities/voice.dart';

// The steps' list statuses live in core; re-exported for the steps.
export '../../../../core/utils/load_status.dart';

/// Where saving the reason stands ("Create Goal" on the last step).
enum SaveStatus { idle, saving, saved, failed }

/// Everything the Create Goal flow collects, step by step, in one place: the mother
/// page's BLoC keeps it all so the last step can save the goal in one go.
class CreateReasonState extends Equatable {
  /// The steps, by their index in the page (the order of `CreateReasonPage._steps`).
  static const int topicStep = 0;
  static const int purposeStep = 1;
  static const int matterStep = 2;
  static const int voiceStep = 3;

  /// 0-based index of the step showing now.
  final int stepIndex;

  /// Step 1 data: the topic chips (saved copy, live), the general whys (for a topic
  /// the person wrote themselves), and the answer: a tapped chip ([selectedTopicId])
  /// or the person's own words ([topicText]); never both.
  final List<GoalTopic> topics;
  final LoadStatus topicsStatus;
  final List<String> generalWhys;
  final int? selectedTopicId;
  final String topicText;

  /// Voices (saved copy, live), loaded as soon as the page opens because a later step
  /// needs them. Their `audio` and `avatar` are server paths: use `voice.audioUrl` /
  /// `voice.avatarUrl`.
  final List<Voice> voices;
  final LoadStatus voicesStatus;

  /// Step 2 data: "What are you working toward?" as the user wrote, spoke or picked it.
  final String purpose;


  /// Step 3 data: "Why does it matter to you?" as written, spoken or picked.
  final String matter;

  /// Step 4 data: the chosen voice (from [voices]).
  final int? selectedVoiceId;

  /// Step 4 data too: the sound types (tones; loaded when the page opens) and the
  /// chosen one (the server's default until the user picks).
  final List<SoundType> soundTypes;
  final LoadStatus soundTypesStatus;
  final int? selectedSoundId;

  /// Saving the goal, and the saved goal (server id, name) once it is.
  final SaveStatus saveStatus;
  final Reason? createdReason;

  const CreateReasonState({
    this.stepIndex = 0,
    this.topics = const [],
    this.topicsStatus = LoadStatus.loading,
    this.generalWhys = const [],
    this.selectedTopicId,
    this.topicText = '',
    this.voices = const [],
    this.voicesStatus = LoadStatus.loading,
    this.purpose = '',
    this.matter = '',
    this.selectedVoiceId,
    this.soundTypes = const [],
    this.soundTypesStatus = LoadStatus.loading,
    this.selectedSoundId,
    this.saveStatus = SaveStatus.idle,
    this.createdReason,
  });

  /// The chip the answer is: the tapped one, else the one whose exact name was typed;
  /// null when the topic is the person's own words (or nothing yet).
  GoalTopic? get chip {
    for (final topic in topics) {
      if (topic.id == selectedTopicId) return topic;
    }
    return selectedTopicId != null ? null : topicNamed(topics, topicText);
  }

  /// The first step's answer, as the later steps read it.
  TopicAnswer get answer => TopicAnswer(chip: chip, text: topicText);

  /// What the goal is about, in words: the chip's label or the typed text (trimmed,
  /// at most [AppConstant.reasonNameMaxLength] characters).
  String get topic => clipToWord(answer.label, AppConstant.reasonNameMaxLength);

  /// How the goal must be spoken to.
  GoalFocus get focus => answer.gentle ? GoalFocus.gentle : GoalFocus.general;

  /// The goals the Goal step suggests: the chip's own; none for the person's own words.
  List<String> get goalSuggestions => chip?.goals ?? const [];

  /// The whys the Why step suggests: the chip's own, or the general ones.
  List<String> get whySuggestions => chip?.whys ?? generalWhys;

  /// The chosen sound type: the picked one, else the server's default.
  SoundType? get selectedSound {
    for (final sound in soundTypes) {
      if (sound.id == selectedSoundId) return sound;
    }
    return SoundType.defaultOf(soundTypes);
  }

  /// The chosen voice: the picked one, else the first (as shown on the step).
  Voice? get selectedVoice {
    for (final voice in voices) {
      if (voice.id == selectedVoiceId) return voice;
    }
    return voices.isEmpty ? null : voices.first;
  }

  /// Whether the current step is complete, so "Continue" is enabled.
  bool get canContinue => switch (stepIndex) {
    topicStep => answer.ready,
    purposeStep => PurposeText.ready(purpose),
    matterStep => PurposeText.whyReady(matter),
    voiceStep =>
      selectedVoice != null &&
          selectedSound != null &&
          saveStatus != SaveStatus.saving,
    _ => false,
  };

  /// How far through the flow the current step is, 0..1 (for the top progress bar).
  double get progress => (stepIndex + 1) / AppConstant.createReasonStepCount;

  CreateReasonState copyWith({
    int? stepIndex,
    List<GoalTopic>? topics,
    LoadStatus? topicsStatus,
    List<String>? generalWhys,
    int? Function()? selectedTopicId,
    String? topicText,
    List<Voice>? voices,
    LoadStatus? voicesStatus,
    String? purpose,
    String? matter,
    int? Function()? selectedVoiceId,
    List<SoundType>? soundTypes,
    LoadStatus? soundTypesStatus,
    int? Function()? selectedSoundId,
    SaveStatus? saveStatus,
    Reason? Function()? createdReason,
  }) => CreateReasonState(
    stepIndex: stepIndex ?? this.stepIndex,
    topics: topics ?? this.topics,
    topicsStatus: topicsStatus ?? this.topicsStatus,
    generalWhys: generalWhys ?? this.generalWhys,
    selectedTopicId: selectedTopicId == null
        ? this.selectedTopicId
        : selectedTopicId(),
    topicText: topicText ?? this.topicText,
    voices: voices ?? this.voices,
    voicesStatus: voicesStatus ?? this.voicesStatus,
    purpose: purpose ?? this.purpose,
    matter: matter ?? this.matter,
    selectedVoiceId: selectedVoiceId == null
        ? this.selectedVoiceId
        : selectedVoiceId(),
    soundTypes: soundTypes ?? this.soundTypes,
    soundTypesStatus: soundTypesStatus ?? this.soundTypesStatus,
    selectedSoundId: selectedSoundId == null
        ? this.selectedSoundId
        : selectedSoundId(),
    saveStatus: saveStatus ?? this.saveStatus,
    createdReason: createdReason == null ? this.createdReason : createdReason(),
  );

  @override
  List<Object?> get props => [
    stepIndex,
    topics,
    topicsStatus,
    generalWhys,
    selectedTopicId,
    topicText,
    voices,
    voicesStatus,
    purpose,
    matter,
    selectedVoiceId,
    soundTypes,
    soundTypesStatus,
    selectedSoundId,
    saveStatus,
    createdReason,
  ];
}
