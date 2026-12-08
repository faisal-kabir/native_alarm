import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'Eala'**
  String get app_name;

  /// No description provided for @common_allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get common_allow;

  /// No description provided for @common_not_now.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get common_not_now;

  /// No description provided for @common_continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get common_continue;

  /// No description provided for @common_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get common_back;

  /// No description provided for @common_progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get common_progress;

  /// No description provided for @common_try_again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get common_try_again;

  /// No description provided for @alarm_permission_title.
  ///
  /// In en, this message translates to:
  /// **'Permission needed'**
  String get alarm_permission_title;

  /// No description provided for @alarm_permission_notifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications so the alarm can alert you.'**
  String get alarm_permission_notifications;

  /// No description provided for @alarm_permission_full_screen.
  ///
  /// In en, this message translates to:
  /// **'Allow full-screen alarms so the alarm screen can appear over the lock screen.'**
  String get alarm_permission_full_screen;

  /// No description provided for @alarm_permission_overlay.
  ///
  /// In en, this message translates to:
  /// **'Allow \"Display over other apps\" so the alarm screen can open while you are using the phone.'**
  String get alarm_permission_overlay;

  /// No description provided for @alarm_permission_exact_alarm.
  ///
  /// In en, this message translates to:
  /// **'Allow exact alarms so the alarm rings on time.'**
  String get alarm_permission_exact_alarm;

  /// No description provided for @tab_alarms.
  ///
  /// In en, this message translates to:
  /// **'Alarms'**
  String get tab_alarms;

  /// No description provided for @tab_reasons.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get tab_reasons;

  /// No description provided for @tab_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tab_settings;

  /// No description provided for @my_alarms_title.
  ///
  /// In en, this message translates to:
  /// **'My Alarms'**
  String get my_alarms_title;

  /// No description provided for @alarm_ringing_fallback_title.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get alarm_ringing_fallback_title;

  /// No description provided for @alarm_ringing_snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze for {minutes} min'**
  String alarm_ringing_snooze(int minutes);

  /// No description provided for @alarm_ringing_snoozed.
  ///
  /// In en, this message translates to:
  /// **'Alarm snoozed for {minutes} minutes'**
  String alarm_ringing_snoozed(int minutes);

  /// No description provided for @alarm_ringing_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get alarm_ringing_stop;

  /// No description provided for @message_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load this message.'**
  String get message_load_failed;

  /// No description provided for @message_ringing_title.
  ///
  /// In en, this message translates to:
  /// **'Alarm ringing'**
  String get message_ringing_title;

  /// No description provided for @message_ringing_body.
  ///
  /// In en, this message translates to:
  /// **'Play your message, or dismiss the alarm.'**
  String get message_ringing_body;

  /// No description provided for @message_dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get message_dismiss;

  /// No description provided for @message_play.
  ///
  /// In en, this message translates to:
  /// **'Play message'**
  String get message_play;

  /// No description provided for @message_status_playing.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get message_status_playing;

  /// No description provided for @message_status_paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get message_status_paused;

  /// No description provided for @message_status_ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get message_status_ready;

  /// No description provided for @message_tap_to_play.
  ///
  /// In en, this message translates to:
  /// **'Tap to play message'**
  String get message_tap_to_play;

  /// No description provided for @my_alarms_your_alarms.
  ///
  /// In en, this message translates to:
  /// **'Your alarms'**
  String get my_alarms_your_alarms;

  /// The limit shown beside the slot pills (alarms, goals).
  ///
  /// In en, this message translates to:
  /// **'Up to {count}'**
  String slot_meter_label(int count);

  /// Screen reader label of the slot meter.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} alarms'**
  String my_alarms_slot_meter_semantics(int count);

  /// No description provided for @my_alarms_thought_semantics.
  ///
  /// In en, this message translates to:
  /// **'Today\'s thought'**
  String get my_alarms_thought_semantics;

  /// No description provided for @my_alarms_add_first_alarm_title.
  ///
  /// In en, this message translates to:
  /// **'Set your first alarm'**
  String get my_alarms_add_first_alarm_title;

  /// No description provided for @my_alarms_add_first_alarm_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a time and a goal.'**
  String get my_alarms_add_first_alarm_subtitle;

  /// No description provided for @my_alarms_add_alarm.
  ///
  /// In en, this message translates to:
  /// **'Add alarm'**
  String get my_alarms_add_alarm;

  /// No description provided for @reasons_title.
  ///
  /// In en, this message translates to:
  /// **'My Goals'**
  String get reasons_title;

  /// No description provided for @reasons_all_goals.
  ///
  /// In en, this message translates to:
  /// **'All goals'**
  String get reasons_all_goals;

  /// Screen reader label of the goals slot meter.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} goals'**
  String reasons_slot_meter_semantics(int count);

  /// No description provided for @reasons_guide_title.
  ///
  /// In en, this message translates to:
  /// **'How goals work'**
  String get reasons_guide_title;

  /// The goals slot meter's explanation.
  ///
  /// In en, this message translates to:
  /// **'A goal is what you want, and why. It’s what you wake up to.\nSave up to {goals} goals. Up to {alarms} can be on alarms.\nHave {goals}? Delete one to add a new one.'**
  String reasons_guide_message(int goals, int alarms);

  /// New Goal tapped with every goal place taken.
  ///
  /// In en, this message translates to:
  /// **'You have {count} goals'**
  String reasons_full_title(int count);

  /// No description provided for @reasons_full_message.
  ///
  /// In en, this message translates to:
  /// **'That’s the most you can save. Delete one to add a new one.\nOpen a goal, tap ••• and choose Delete.'**
  String get reasons_full_message;

  /// No description provided for @common_got_it.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get common_got_it;

  /// No description provided for @reason_ready_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get reason_ready_done;

  /// No description provided for @reasons_add_first_title.
  ///
  /// In en, this message translates to:
  /// **'Add your first Goal'**
  String get reasons_add_first_title;

  /// No description provided for @reasons_add_first_subtitle.
  ///
  /// In en, this message translates to:
  /// **'The why behind your day.'**
  String get reasons_add_first_subtitle;

  /// No description provided for @reasons_add_label.
  ///
  /// In en, this message translates to:
  /// **'New Goal'**
  String get reasons_add_label;

  /// Second line of a goal row: the voice that speaks it and its tone.
  ///
  /// In en, this message translates to:
  /// **'{voice} · {tone}'**
  String reason_row_subtitle(String voice, String tone);

  /// Screen reader label of a reason row; note is empty or one of the alarm notes below.
  ///
  /// In en, this message translates to:
  /// **'{name}. {voice}’s voice, {tone} tone.{note}'**
  String reason_row_semantics(
    String name,
    String voice,
    String tone,
    String note,
  );

  /// Heading of the first Create Reason step. Words between stars are drawn in the brand colour.
  ///
  /// In en, this message translates to:
  /// **'What\'s your goal *about?*'**
  String get create_reason_area_title;

  /// No description provided for @common_list_error.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load the list. Check your connection and try again.'**
  String get common_list_error;

  /// No description provided for @common_list_empty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to choose from yet.'**
  String get common_list_empty;

  /// No description provided for @create_reason_topic_semantics.
  ///
  /// In en, this message translates to:
  /// **'Search or type your own'**
  String get create_reason_topic_semantics;

  /// No description provided for @create_reason_topic_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get create_reason_topic_more;

  /// No description provided for @create_reason_topic_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get create_reason_topic_clear;

  /// No description provided for @create_reason_purpose_hint.
  ///
  /// In en, this message translates to:
  /// **'In your own words'**
  String get create_reason_purpose_hint;

  /// No description provided for @create_reason_suggestions_label.
  ///
  /// In en, this message translates to:
  /// **'Or start from one of these'**
  String get create_reason_suggestions_label;

  /// No description provided for @suggestions_more_ideas.
  ///
  /// In en, this message translates to:
  /// **'More ideas'**
  String get suggestions_more_ideas;

  /// No description provided for @suggestions_more_ideas_semantics.
  ///
  /// In en, this message translates to:
  /// **'Show more ideas'**
  String get suggestions_more_ideas_semantics;

  /// No description provided for @suggestions_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load ideas.'**
  String get suggestions_load_failed;

  /// No description provided for @create_reason_matter_hint.
  ///
  /// In en, this message translates to:
  /// **'This matters to me because…'**
  String get create_reason_matter_hint;

  /// No description provided for @common_skip_for_now.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get common_skip_for_now;

  /// No description provided for @create_reason_sound_semantics.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get create_reason_sound_semantics;

  /// No description provided for @create_reason_example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get create_reason_example;

  /// No description provided for @create_reason_length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get create_reason_length;

  /// No description provided for @create_reason_length_30.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get create_reason_length_30;

  /// No description provided for @create_reason_length_30_note.
  ///
  /// In en, this message translates to:
  /// **'A line to get you upright.'**
  String get create_reason_length_30_note;

  /// No description provided for @create_reason_length_45.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get create_reason_length_45;

  /// No description provided for @create_reason_length_45_note.
  ///
  /// In en, this message translates to:
  /// **'A full thought, not a ramble.'**
  String get create_reason_length_45_note;

  /// No description provided for @create_reason_create.
  ///
  /// In en, this message translates to:
  /// **'Create Goal'**
  String get create_reason_create;

  /// No description provided for @seconds_short.
  ///
  /// In en, this message translates to:
  /// **'{seconds} sec'**
  String seconds_short(int seconds);

  /// Heading after a goal is saved. Words between stars are drawn in the brand colour.
  ///
  /// In en, this message translates to:
  /// **'Your goal is *ready*.'**
  String get reason_ready_title;

  /// No description provided for @reason_ready_announcement.
  ///
  /// In en, this message translates to:
  /// **'Your goal is ready.'**
  String get reason_ready_announcement;

  /// No description provided for @reason_ready_topic.
  ///
  /// In en, this message translates to:
  /// **'Wake up for'**
  String get reason_ready_topic;

  /// No description provided for @reason_ready_goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get reason_ready_goal;

  /// No description provided for @reason_ready_why.
  ///
  /// In en, this message translates to:
  /// **'Why'**
  String get reason_ready_why;

  /// No description provided for @reason_ready_voice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get reason_ready_voice;

  /// No description provided for @reason_ready_tone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get reason_ready_tone;

  /// No description provided for @reason_ready_use_with_alarm.
  ///
  /// In en, this message translates to:
  /// **'Use with alarm'**
  String get reason_ready_use_with_alarm;

  /// No description provided for @reason_ready_save_for_later.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get reason_ready_save_for_later;

  /// No description provided for @reason_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Name this goal'**
  String get reason_name_hint;

  /// No description provided for @reason_name_label.
  ///
  /// In en, this message translates to:
  /// **'Goal name'**
  String get reason_name_label;

  /// No description provided for @reason_name_save.
  ///
  /// In en, this message translates to:
  /// **'Save name'**
  String get reason_name_save;

  /// No description provided for @reason_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your goal. Check your connection and try again.'**
  String get reason_save_failed;

  /// No description provided for @reason_rename_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t rename it. Check your connection and try again.'**
  String get reason_rename_failed;

  /// No description provided for @common_saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get common_saving;

  /// No description provided for @voice_play.
  ///
  /// In en, this message translates to:
  /// **'Hear {name}'**
  String voice_play(String name);

  /// No description provided for @voice_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop {name}'**
  String voice_stop(String name);

  /// No description provided for @voice_group_semantics.
  ///
  /// In en, this message translates to:
  /// **'{group} voices'**
  String voice_group_semantics(String group);

  /// No description provided for @voice_play_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play this voice. Check your connection and try again.'**
  String get voice_play_failed;

  /// Between short facts on one line, e.g. Female · American · Warm.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get list_separator;

  /// No description provided for @dictation_start.
  ///
  /// In en, this message translates to:
  /// **'Say it out loud'**
  String get dictation_start;

  /// No description provided for @dictation_discard.
  ///
  /// In en, this message translates to:
  /// **'Discard what you said'**
  String get dictation_discard;

  /// No description provided for @dictation_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop and use what you said'**
  String get dictation_stop;

  /// No description provided for @dictation_listening.
  ///
  /// In en, this message translates to:
  /// **'Listening… say it however it comes out.'**
  String get dictation_listening;

  /// No description provided for @dictation_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice input isn’t available. Allow the microphone and speech recognition for Eala in Settings.'**
  String get dictation_unavailable;

  /// Characters typed out of the maximum, shown under a text field near its limit.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max}'**
  String text_counter(int count, int max);

  /// No description provided for @reason_alarm_on_note.
  ///
  /// In en, this message translates to:
  /// **' Played by an alarm.'**
  String get reason_alarm_on_note;

  /// No description provided for @reason_alarm_off_note.
  ///
  /// In en, this message translates to:
  /// **' Its alarm is off.'**
  String get reason_alarm_off_note;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_set_your_name.
  ///
  /// In en, this message translates to:
  /// **'Set your name'**
  String get settings_set_your_name;

  /// No description provided for @settings_not_signed_in.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get settings_not_signed_in;

  /// Screen reader label of the account card.
  ///
  /// In en, this message translates to:
  /// **'{name}. {subtitle}'**
  String settings_profile_semantics(String name, String subtitle);

  /// No description provided for @settings_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_notify_billing.
  ///
  /// In en, this message translates to:
  /// **'Trial & billing'**
  String get settings_notify_billing;

  /// No description provided for @settings_notify_alarms.
  ///
  /// In en, this message translates to:
  /// **'Alarm reminders'**
  String get settings_notify_alarms;

  /// No description provided for @settings_notify_quotes.
  ///
  /// In en, this message translates to:
  /// **'Thoughts for the day'**
  String get settings_notify_quotes;

  /// No description provided for @settings_notifications_note.
  ///
  /// In en, this message translates to:
  /// **'These settings don’t affect your alarms.'**
  String get settings_notifications_note;

  /// No description provided for @settings_subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settings_subscription;

  /// No description provided for @settings_plan_free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get settings_plan_free;

  /// No description provided for @settings_support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settings_support;

  /// No description provided for @settings_help.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get settings_help;

  /// No description provided for @settings_faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get settings_faq;

  /// No description provided for @settings_request_feature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get settings_request_feature;

  /// No description provided for @settings_leave_review.
  ///
  /// In en, this message translates to:
  /// **'Leave a review'**
  String get settings_leave_review;

  /// No description provided for @settings_legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get settings_legal;

  /// No description provided for @settings_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settings_privacy;

  /// No description provided for @settings_terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settings_terms;

  /// No description provided for @settings_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settings_account;

  /// No description provided for @settings_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get settings_sign_in;

  /// No description provided for @settings_sign_out.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get settings_sign_out;

  /// No description provided for @settings_signed_in_apple.
  ///
  /// In en, this message translates to:
  /// **'Signed in with Apple'**
  String get settings_signed_in_apple;

  /// No description provided for @settings_signed_in_google.
  ///
  /// In en, this message translates to:
  /// **'Signed in with Google'**
  String get settings_signed_in_google;

  /// No description provided for @settings_signed_in_device.
  ///
  /// In en, this message translates to:
  /// **'Signed in on this device'**
  String get settings_signed_in_device;

  /// No description provided for @settings_sign_in_note.
  ///
  /// In en, this message translates to:
  /// **'Keep your goals, alarms and Premium if you delete the app or switch phones.'**
  String get settings_sign_in_note;

  /// No description provided for @account_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get account_profile_title;

  /// No description provided for @account_profile_back.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get account_profile_back;

  /// No description provided for @account_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get account_save;

  /// No description provided for @account_your_name.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get account_your_name;

  /// No description provided for @account_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get account_name_hint;

  /// No description provided for @account_name_semantics.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get account_name_semantics;

  /// No description provided for @account_section.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account_section;

  /// No description provided for @account_signed_in_with.
  ///
  /// In en, this message translates to:
  /// **'Signed in with'**
  String get account_signed_in_with;

  /// No description provided for @account_provider_apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get account_provider_apple;

  /// No description provided for @account_provider_google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get account_provider_google;

  /// No description provided for @account_provider_device.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get account_provider_device;

  /// No description provided for @account_sign_out_title.
  ///
  /// In en, this message translates to:
  /// **'Sign out of Eala?'**
  String get account_sign_out_title;

  /// No description provided for @account_sign_out_message.
  ///
  /// In en, this message translates to:
  /// **'Your goals stay with your account. Sign back in any time to pick up where you left off.'**
  String get account_sign_out_message;

  /// No description provided for @account_sign_in_title.
  ///
  /// In en, this message translates to:
  /// **'Keep your goals safe'**
  String get account_sign_in_title;

  /// No description provided for @account_sign_in_subtitle.
  ///
  /// In en, this message translates to:
  /// **'So they follow you to any phone.'**
  String get account_sign_in_subtitle;

  /// No description provided for @account_sign_in_apple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get account_sign_in_apple;

  /// No description provided for @account_sign_in_google.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get account_sign_in_google;

  /// No description provided for @account_sign_in_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t sign in. Check your connection and try again.'**
  String get account_sign_in_failed;

  /// No description provided for @account_sign_out_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t sign out. Check your connection and try again.'**
  String get account_sign_out_failed;

  /// No description provided for @account_name_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your name. Check your connection and try again.'**
  String get account_name_failed;

  /// No description provided for @settings_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settings_delete_account;

  /// App name, version and build number at the bottom of Settings.
  ///
  /// In en, this message translates to:
  /// **'{name} {version} ({build})'**
  String settings_version(String name, String version, String build);

  /// No description provided for @common_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_close;

  /// No description provided for @common_add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get common_add;

  /// No description provided for @sheet_no_changes.
  ///
  /// In en, this message translates to:
  /// **'No Changes'**
  String get sheet_no_changes;

  /// No description provided for @sheet_use_this.
  ///
  /// In en, this message translates to:
  /// **'Use This'**
  String get sheet_use_this;

  /// No description provided for @sheet_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sheet_remove;

  /// Button of a choice sheet once another row is chosen, e.g. "Use Career".
  ///
  /// In en, this message translates to:
  /// **'Use {name}'**
  String sheet_use_choice(String name);

  /// No description provided for @reason_detail_back.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get reason_detail_back;

  /// No description provided for @reason_detail_about.
  ///
  /// In en, this message translates to:
  /// **'What it\'s about'**
  String get reason_detail_about;

  /// No description provided for @reason_detail_speaks.
  ///
  /// In en, this message translates to:
  /// **'How it speaks'**
  String get reason_detail_speaks;

  /// No description provided for @reason_detail_alarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get reason_detail_alarm;

  /// No description provided for @reason_detail_no_alarm.
  ///
  /// In en, this message translates to:
  /// **'Not in an alarm yet.'**
  String get reason_detail_no_alarm;

  /// No description provided for @reason_detail_area.
  ///
  /// In en, this message translates to:
  /// **'Area of life'**
  String get reason_detail_area;

  /// No description provided for @reason_detail_purpose.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get reason_detail_purpose;

  /// No description provided for @reason_detail_why.
  ///
  /// In en, this message translates to:
  /// **'Why'**
  String get reason_detail_why;

  /// No description provided for @reason_detail_tone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get reason_detail_tone;

  /// No description provided for @reason_detail_voice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get reason_detail_voice;

  /// No description provided for @reason_detail_length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get reason_detail_length;

  /// No description provided for @reason_detail_length_value.
  ///
  /// In en, this message translates to:
  /// **'{name} · {seconds}s'**
  String reason_detail_length_value(String name, int seconds);

  /// No description provided for @reason_detail_use_length.
  ///
  /// In en, this message translates to:
  /// **'Use {name} · {seconds} sec'**
  String reason_detail_use_length(String name, int seconds);

  /// A row of the reason screen for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}.{changed} Change'**
  String reason_detail_row_semantics(
    String label,
    String value,
    String changed,
  );

  /// No description provided for @reason_detail_changed_note.
  ///
  /// In en, this message translates to:
  /// **' Changed, not saved.'**
  String get reason_detail_changed_note;

  /// No description provided for @reason_detail_save.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get reason_detail_save;

  /// No description provided for @reason_detail_discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get reason_detail_discard;

  /// No description provided for @reason_detail_caption.
  ///
  /// In en, this message translates to:
  /// **'Changes will apply from your next new message.'**
  String get reason_detail_caption;

  /// No description provided for @reason_detail_discard_title.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get reason_detail_discard_title;

  /// No description provided for @reason_detail_discard_message.
  ///
  /// In en, this message translates to:
  /// **'This goal stays as it is now.'**
  String get reason_detail_discard_message;

  /// No description provided for @reason_detail_keep_editing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get reason_detail_keep_editing;

  /// No description provided for @reason_detail_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your changes. Check your connection and try again.'**
  String get reason_detail_save_failed;

  /// No description provided for @common_more_below.
  ///
  /// In en, this message translates to:
  /// **'More below'**
  String get common_more_below;

  /// No description provided for @reason_detail_area_sheet.
  ///
  /// In en, this message translates to:
  /// **'What part of life is this for?'**
  String get reason_detail_area_sheet;

  /// No description provided for @reason_detail_keep_area.
  ///
  /// In en, this message translates to:
  /// **'Keep This Area'**
  String get reason_detail_keep_area;

  /// No description provided for @reason_detail_purpose_sheet.
  ///
  /// In en, this message translates to:
  /// **'What are you working toward?'**
  String get reason_detail_purpose_sheet;

  /// No description provided for @reason_detail_why_sheet.
  ///
  /// In en, this message translates to:
  /// **'Why does it matter to you?'**
  String get reason_detail_why_sheet;

  /// No description provided for @reason_detail_purpose_short.
  ///
  /// In en, this message translates to:
  /// **'A few more words, so we can write for you.'**
  String get reason_detail_purpose_short;

  /// No description provided for @reason_detail_why_short.
  ///
  /// In en, this message translates to:
  /// **'A little more, if you can.'**
  String get reason_detail_why_short;

  /// No description provided for @reason_detail_length_sheet.
  ///
  /// In en, this message translates to:
  /// **'How long should it speak?'**
  String get reason_detail_length_sheet;

  /// No description provided for @reason_detail_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get reason_detail_more;

  /// No description provided for @reason_detail_connect_alarm.
  ///
  /// In en, this message translates to:
  /// **'Connect an alarm'**
  String get reason_detail_connect_alarm;

  /// No description provided for @common_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel;

  /// No description provided for @common_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get common_delete;

  /// No description provided for @reason_actions_use_with_alarm.
  ///
  /// In en, this message translates to:
  /// **'Use with an alarm'**
  String get reason_actions_use_with_alarm;

  /// No description provided for @reason_actions_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete Goal'**
  String get reason_actions_delete;

  /// Asks before a reason is deleted.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String reason_delete_title(String name);

  /// No description provided for @reason_delete_message.
  ///
  /// In en, this message translates to:
  /// **'This can’t be undone.'**
  String get reason_delete_message;

  /// No description provided for @reason_delete_alarm_message.
  ///
  /// In en, this message translates to:
  /// **'Its alarm will be deleted too. Every alarm needs a goal.'**
  String get reason_delete_alarm_message;

  /// No description provided for @reason_delete_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete this goal. Check your connection and try again.'**
  String get reason_delete_failed;

  /// No description provided for @common_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get common_ok;

  /// Title of the alarm editor for a new alarm.
  ///
  /// In en, this message translates to:
  /// **'Add Alarm'**
  String get create_alarm_title;

  /// No description provided for @create_alarm_section.
  ///
  /// In en, this message translates to:
  /// **'What you’ll hear'**
  String get create_alarm_section;

  /// No description provided for @create_alarm_choose_reason.
  ///
  /// In en, this message translates to:
  /// **'Choose a goal'**
  String get create_alarm_choose_reason;

  /// When there is no reason left to pick: the tap opens the reason maker.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get create_alarm_add_reason;

  /// No description provided for @create_alarm_reason_hint.
  ///
  /// In en, this message translates to:
  /// **'What should Eala say?'**
  String get create_alarm_reason_hint;

  /// No description provided for @create_alarm_choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get create_alarm_choose;

  /// No description provided for @create_alarm_change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get create_alarm_change;

  /// No description provided for @create_alarm_soundtrack.
  ///
  /// In en, this message translates to:
  /// **'Soundtrack'**
  String get create_alarm_soundtrack;

  /// No description provided for @create_alarm_alarm_sound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get create_alarm_alarm_sound;

  /// No description provided for @create_alarm_ring_again.
  ///
  /// In en, this message translates to:
  /// **'Ring again if I’m not up'**
  String get create_alarm_ring_again;

  /// No description provided for @create_alarm_again_off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get create_alarm_again_off;

  /// No description provided for @create_alarm_again_once.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get create_alarm_again_once;

  /// No description provided for @create_alarm_again_twice.
  ///
  /// In en, this message translates to:
  /// **'Twice'**
  String get create_alarm_again_twice;

  /// Under "Ring again" = Off; {count} is create_alarm_again_count_0, drawn white.
  ///
  /// In en, this message translates to:
  /// **'Rings {count}. Stopping it ends it.'**
  String create_alarm_again_note_0(String count);

  /// Ring again = Once; {count} is drawn white.
  ///
  /// In en, this message translates to:
  /// **'{count}, 5 minutes later.'**
  String create_alarm_again_note_1(String count);

  /// Ring again = Twice; {count} is drawn white.
  ///
  /// In en, this message translates to:
  /// **'{count}, 5 minutes apart.'**
  String create_alarm_again_note_2(String count);

  /// No description provided for @create_alarm_again_count_0.
  ///
  /// In en, this message translates to:
  /// **'once'**
  String get create_alarm_again_count_0;

  /// No description provided for @create_alarm_again_count_1.
  ///
  /// In en, this message translates to:
  /// **'1 more ring'**
  String get create_alarm_again_count_1;

  /// No description provided for @create_alarm_again_count_2.
  ///
  /// In en, this message translates to:
  /// **'2 more rings'**
  String get create_alarm_again_count_2;

  /// No description provided for @create_alarm_enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get create_alarm_enabled;

  /// No description provided for @create_alarm_blocked_title.
  ///
  /// In en, this message translates to:
  /// **'This alarm won’t ring'**
  String get create_alarm_blocked_title;

  /// No description provided for @create_alarm_blocked_action.
  ///
  /// In en, this message translates to:
  /// **'Enable Alarm Access'**
  String get create_alarm_blocked_action;

  /// No description provided for @create_alarm_save.
  ///
  /// In en, this message translates to:
  /// **'Save Alarm'**
  String get create_alarm_save;

  /// No description provided for @create_alarm_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Alarm'**
  String get create_alarm_edit_title;

  /// No description provided for @create_alarm_save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get create_alarm_save_changes;

  /// No description provided for @create_alarm_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete Alarm'**
  String get create_alarm_delete;

  /// No description provided for @create_alarm_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save the alarm. Try again.'**
  String get create_alarm_save_failed;

  /// No description provided for @create_alarm_limit_title.
  ///
  /// In en, this message translates to:
  /// **'Alarm limit'**
  String get create_alarm_limit_title;

  /// No description provided for @create_alarm_limit_note.
  ///
  /// In en, this message translates to:
  /// **'You can have up to {count} alarms.'**
  String create_alarm_limit_note(int count);

  /// No description provided for @create_alarm_add_time.
  ///
  /// In en, this message translates to:
  /// **'Add another time'**
  String get create_alarm_add_time;

  /// No description provided for @create_alarm_hint_once.
  ///
  /// In en, this message translates to:
  /// **'Rings once · tap days to repeat'**
  String get create_alarm_hint_once;

  /// A day moved to another time card; shown for a moment.
  ///
  /// In en, this message translates to:
  /// **'{day} moved from {time}'**
  String create_alarm_moved(String day, String time);

  /// Screen reader: a day another time card rings.
  ///
  /// In en, this message translates to:
  /// **'{day}, rings at {time}. Move it here'**
  String create_alarm_day_away(String day, String time);

  /// Screen reader: a time card header.
  ///
  /// In en, this message translates to:
  /// **'{time}, {repeat}. {hint}'**
  String create_alarm_card_semantics(String time, String repeat, String hint);

  /// No description provided for @create_alarm_close_clock.
  ///
  /// In en, this message translates to:
  /// **'Close the clock'**
  String get create_alarm_close_clock;

  /// No description provided for @create_alarm_open_clock.
  ///
  /// In en, this message translates to:
  /// **'Change the time'**
  String get create_alarm_open_clock;

  /// No description provided for @create_alarm_hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get create_alarm_hour;

  /// No description provided for @create_alarm_minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get create_alarm_minute;

  /// No description provided for @create_alarm_meridiem.
  ///
  /// In en, this message translates to:
  /// **'AM or PM'**
  String get create_alarm_meridiem;

  /// No description provided for @repeat_once.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get repeat_once;

  /// No description provided for @repeat_every_day.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get repeat_every_day;

  /// No description provided for @repeat_weekdays.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get repeat_weekdays;

  /// No description provided for @repeat_weekends.
  ///
  /// In en, this message translates to:
  /// **'Weekends'**
  String get repeat_weekends;

  /// No description provided for @repeat_every_single.
  ///
  /// In en, this message translates to:
  /// **'Every {day}'**
  String repeat_every_single(String day);

  /// No description provided for @repeat_every_except.
  ///
  /// In en, this message translates to:
  /// **'Every day except {days}'**
  String repeat_every_except(String days);

  /// The seven short day names, Sunday first, comma-separated.
  ///
  /// In en, this message translates to:
  /// **'Sun,Mon,Tue,Wed,Thu,Fri,Sat'**
  String get day_short;

  /// The seven day names, Sunday first, comma-separated.
  ///
  /// In en, this message translates to:
  /// **'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday'**
  String get day_names;

  /// No description provided for @reason_picker_title.
  ///
  /// In en, this message translates to:
  /// **'What should wake you up?'**
  String get reason_picker_title;

  /// No description provided for @reason_picker_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Each alarm plays one goal.'**
  String get reason_picker_subtitle;

  /// No description provided for @reason_picker_all_taken.
  ///
  /// In en, this message translates to:
  /// **'Every goal already has an alarm.'**
  String get reason_picker_all_taken;

  /// No description provided for @reason_picker_select.
  ///
  /// In en, this message translates to:
  /// **'Select Goal'**
  String get reason_picker_select;

  /// No description provided for @reason_picker_new.
  ///
  /// In en, this message translates to:
  /// **'New Goal'**
  String get reason_picker_new;

  /// No description provided for @reason_picker_none.
  ///
  /// In en, this message translates to:
  /// **'You don’t have any goals yet.'**
  String get reason_picker_none;

  /// No description provided for @soundtrack_sheet_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Music that plays behind your message.'**
  String get soundtrack_sheet_subtitle;

  /// No description provided for @soundtrack_sheet_select.
  ///
  /// In en, this message translates to:
  /// **'Select Soundtrack'**
  String get soundtrack_sheet_select;

  /// No description provided for @alarm_sound_sheet_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap play to hear it.'**
  String get alarm_sound_sheet_subtitle;

  /// No description provided for @alarm_sound_sheet_select.
  ///
  /// In en, this message translates to:
  /// **'Select Sound'**
  String get alarm_sound_sheet_select;

  /// Screen reader: one alarm card.
  ///
  /// In en, this message translates to:
  /// **'{time}, {repeat}. {reason}. {status}'**
  String my_alarms_alarm_semantics(
    String time,
    String repeat,
    String reason,
    String status,
  );

  /// The section title once there is an alarm.
  ///
  /// In en, this message translates to:
  /// **'Next alarm'**
  String get my_alarms_next_alarm;

  /// Beside the slot pills once there is an alarm.
  ///
  /// In en, this message translates to:
  /// **'{used} of {total}'**
  String slot_meter_used(int used, int total);

  /// No description provided for @my_alarms_next_ring.
  ///
  /// In en, this message translates to:
  /// **'Next ring · {when}'**
  String my_alarms_next_ring(String when);

  /// No description provided for @my_alarms_tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get my_alarms_tomorrow;

  /// No description provided for @my_alarms_off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get my_alarms_off;

  /// No description provided for @my_alarms_all_alarms.
  ///
  /// In en, this message translates to:
  /// **'All alarms'**
  String get my_alarms_all_alarms;

  /// A one-off alarm's line: when it rings ("Tomorrow", "in 8 hr 52 min").
  ///
  /// In en, this message translates to:
  /// **'Rings {when} · once'**
  String my_alarms_rings_once(String when);

  /// No description provided for @my_alarms_in_minutes.
  ///
  /// In en, this message translates to:
  /// **'in {n} min'**
  String my_alarms_in_minutes(int n);

  /// No description provided for @my_alarms_in_hours.
  ///
  /// In en, this message translates to:
  /// **'in {h} hr'**
  String my_alarms_in_hours(int h);

  /// No description provided for @my_alarms_in_hours_minutes.
  ///
  /// In en, this message translates to:
  /// **'in {h} hr {m} min'**
  String my_alarms_in_hours_minutes(int h, int m);

  /// No description provided for @my_alarms_blocked.
  ///
  /// In en, this message translates to:
  /// **'Won’t ring · Alarm access is off'**
  String get my_alarms_blocked;

  /// No description provided for @my_alarms_blocked_semantics.
  ///
  /// In en, this message translates to:
  /// **'This alarm won’t ring. Alarm access is off.'**
  String get my_alarms_blocked_semantics;

  /// No description provided for @my_alarms_switch_semantics.
  ///
  /// In en, this message translates to:
  /// **'Alarm at {time}'**
  String my_alarms_switch_semantics(String time);

  /// No description provided for @my_alarms_access_title.
  ///
  /// In en, this message translates to:
  /// **'Alarm access is off'**
  String get my_alarms_access_title;

  /// No description provided for @my_alarms_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete this alarm?'**
  String get my_alarms_delete_title;

  /// No description provided for @my_alarms_delete_message.
  ///
  /// In en, this message translates to:
  /// **'Your goal stays in My Goals.'**
  String get my_alarms_delete_message;

  /// No description provided for @my_alarms_delete_semantics.
  ///
  /// In en, this message translates to:
  /// **'Delete alarm at {time}'**
  String my_alarms_delete_semantics(String time);

  /// No description provided for @my_alarms_delete_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete the alarm. Check your connection and try again.'**
  String get my_alarms_delete_failed;

  /// No description provided for @my_alarms_toggle_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t change the alarm. Try again.'**
  String get my_alarms_toggle_failed;

  /// The seven one-letter day names, Sunday first, comma-separated.
  ///
  /// In en, this message translates to:
  /// **'S,M,T,W,T,F,S'**
  String get day_letters;

  /// No description provided for @onboarding_hook_title.
  ///
  /// In en, this message translates to:
  /// **'Why do you get up in the *morning?*'**
  String get onboarding_hook_title;

  /// No description provided for @onboarding_hook_sub.
  ///
  /// In en, this message translates to:
  /// **'Your alarm has never asked. We will.'**
  String get onboarding_hook_sub;

  /// No description provided for @onboarding_get_started.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboarding_get_started;

  /// No description provided for @onboarding_have_account.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get onboarding_have_account;

  /// No description provided for @onboarding_sign_in_kicker.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get onboarding_sign_in_kicker;

  /// No description provided for @onboarding_sign_in_title.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you *left off.*'**
  String get onboarding_sign_in_title;

  /// No description provided for @onboarding_sign_in_sub.
  ///
  /// In en, this message translates to:
  /// **'Your goals, voices and alarms are waiting. They didn\'t snooze.'**
  String get onboarding_sign_in_sub;

  /// No description provided for @onboarding_sign_in_new.
  ///
  /// In en, this message translates to:
  /// **'New here? Start from the top'**
  String get onboarding_sign_in_new;

  /// No description provided for @onboarding_mirror_kicker.
  ///
  /// In en, this message translates to:
  /// **'Be honest'**
  String get onboarding_mirror_kicker;

  /// No description provided for @onboarding_mirror_title.
  ///
  /// In en, this message translates to:
  /// **'How do your mornings usually go?'**
  String get onboarding_mirror_title;

  /// No description provided for @onboarding_mirror_snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze. Snooze. Snooze.'**
  String get onboarding_mirror_snooze;

  /// No description provided for @onboarding_mirror_racing.
  ///
  /// In en, this message translates to:
  /// **'My mind starts racing'**
  String get onboarding_mirror_racing;

  /// No description provided for @onboarding_mirror_phone.
  ///
  /// In en, this message translates to:
  /// **'I reach for my phone first'**
  String get onboarding_mirror_phone;

  /// No description provided for @onboarding_mirror_drive.
  ///
  /// In en, this message translates to:
  /// **'Fine, but I want more drive'**
  String get onboarding_mirror_drive;

  /// No description provided for @onboarding_snooze_kicker.
  ///
  /// In en, this message translates to:
  /// **'This is the alarm you already have.'**
  String get onboarding_snooze_kicker;

  /// No description provided for @onboarding_snooze_hint_1.
  ///
  /// In en, this message translates to:
  /// **'Tap Snooze. You know you want to.'**
  String get onboarding_snooze_hint_1;

  /// No description provided for @onboarding_snooze_hint_2.
  ///
  /// In en, this message translates to:
  /// **'Again? Sure.'**
  String get onboarding_snooze_hint_2;

  /// No description provided for @onboarding_snooze_hint_3.
  ///
  /// In en, this message translates to:
  /// **'One more. Classic.'**
  String get onboarding_snooze_hint_3;

  /// No description provided for @onboarding_snooze_slide_hint.
  ///
  /// In en, this message translates to:
  /// **'Okay, enough. Slide to stop.'**
  String get onboarding_snooze_slide_hint;

  /// No description provided for @onboarding_snooze_slide.
  ///
  /// In en, this message translates to:
  /// **'slide to stop'**
  String get onboarding_snooze_slide;

  /// No description provided for @onboarding_snooze_alarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get onboarding_snooze_alarm;

  /// No description provided for @onboarding_snooze_result_kicker.
  ///
  /// In en, this message translates to:
  /// **'Three taps later'**
  String get onboarding_snooze_result_kicker;

  /// No description provided for @onboarding_snooze_result_title.
  ///
  /// In en, this message translates to:
  /// **'Gone. Before *breakfast.*'**
  String get onboarding_snooze_result_title;

  /// No description provided for @onboarding_snooze_replay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get onboarding_snooze_replay;

  /// No description provided for @onboarding_year_kicker.
  ///
  /// In en, this message translates to:
  /// **'Now do that every day'**
  String get onboarding_year_kicker;

  /// No description provided for @onboarding_year_title.
  ///
  /// In en, this message translates to:
  /// **'You lose *a week* a year.'**
  String get onboarding_year_title;

  /// No description provided for @onboarding_year_hours_label.
  ///
  /// In en, this message translates to:
  /// **'in bed, not sleeping'**
  String get onboarding_year_hours_label;

  /// No description provided for @onboarding_year_days_label.
  ///
  /// In en, this message translates to:
  /// **'gone, every year'**
  String get onboarding_year_days_label;

  /// No description provided for @onboarding_year_dot.
  ///
  /// In en, this message translates to:
  /// **'Each dot is one day'**
  String get onboarding_year_dot;

  /// No description provided for @onboarding_year_lost.
  ///
  /// In en, this message translates to:
  /// **'Snoozed away'**
  String get onboarding_year_lost;

  /// No description provided for @onboarding_year_grid.
  ///
  /// In en, this message translates to:
  /// **'365 days, 7 lost to snoozing'**
  String get onboarding_year_grid;

  /// No description provided for @onboarding_year_source.
  ///
  /// In en, this message translates to:
  /// **'27 min × 365 days, at iPhone\'s 9-minute snooze.'**
  String get onboarding_year_source;

  /// No description provided for @onboarding_normal_kicker.
  ///
  /// In en, this message translates to:
  /// **'If that stung a little'**
  String get onboarding_normal_kicker;

  /// No description provided for @onboarding_normal_title.
  ///
  /// In en, this message translates to:
  /// **'You\'re not lazy. You\'re *normal.*'**
  String get onboarding_normal_title;

  /// Under the 56% figure.
  ///
  /// In en, this message translates to:
  /// **'of alarm mornings\nstart with snooze'**
  String get onboarding_normal_label;

  /// No description provided for @onboarding_normal_grid.
  ///
  /// In en, this message translates to:
  /// **'56 of 100 mornings snoozed'**
  String get onboarding_normal_grid;

  /// No description provided for @onboarding_normal_source.
  ///
  /// In en, this message translates to:
  /// **'Robbins et al., Scientific Reports. 21,222 people.'**
  String get onboarding_normal_source;

  /// No description provided for @onboarding_normal_sub.
  ///
  /// In en, this message translates to:
  /// **'It\'s not willpower. It\'s what wakes you.'**
  String get onboarding_normal_sub;

  /// No description provided for @onboarding_why_kicker.
  ///
  /// In en, this message translates to:
  /// **'Same time. Different reason.'**
  String get onboarding_why_kicker;

  /// No description provided for @onboarding_why_title.
  ///
  /// In en, this message translates to:
  /// **'Your alarm says when. Eala says *why.*'**
  String get onboarding_why_title;

  /// No description provided for @onboarding_why_your_alarm.
  ///
  /// In en, this message translates to:
  /// **'Your alarm'**
  String get onboarding_why_your_alarm;

  /// No description provided for @onboarding_why_eala.
  ///
  /// In en, this message translates to:
  /// **'Eala'**
  String get onboarding_why_eala;

  /// Seven example goals, separated by |; the Eala card types them in turn.
  ///
  /// In en, this message translates to:
  /// **'Be the dad I never had.|Run my first marathon.|Launch before I’m 30.|Make my mom proud.|Pass the bar this time.|Get strong for my kids.|Write the book. Finally.'**
  String get onboarding_why_goals;

  /// No description provided for @onboarding_why_source.
  ///
  /// In en, this message translates to:
  /// **'Yours will say yours.'**
  String get onboarding_why_source;

  /// No description provided for @onboarding_why_build.
  ///
  /// In en, this message translates to:
  /// **'Build mine'**
  String get onboarding_why_build;

  /// No description provided for @onboarding_kicker_building.
  ///
  /// In en, this message translates to:
  /// **'Building your alarm'**
  String get onboarding_kicker_building;

  /// No description provided for @onboarding_name_title.
  ///
  /// In en, this message translates to:
  /// **'What should Eala *call you?*'**
  String get onboarding_name_title;

  /// No description provided for @onboarding_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get onboarding_name_hint;

  /// No description provided for @onboarding_name_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip. I\'m a person of mystery'**
  String get onboarding_name_skip;

  /// No description provided for @onboarding_soundtrack_title.
  ///
  /// In en, this message translates to:
  /// **'What plays *behind it?*'**
  String get onboarding_soundtrack_title;

  /// No description provided for @onboarding_soundtrack_none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get onboarding_soundtrack_none;

  /// No description provided for @onboarding_soundtrack_none_note.
  ///
  /// In en, this message translates to:
  /// **'Just the voice, nothing behind it'**
  String get onboarding_soundtrack_none_note;

  /// No description provided for @onboarding_when_kicker.
  ///
  /// In en, this message translates to:
  /// **'Last question, promise'**
  String get onboarding_when_kicker;

  /// No description provided for @onboarding_when_title.
  ///
  /// In en, this message translates to:
  /// **'When should Eala *wake you?*'**
  String get onboarding_when_title;

  /// No description provided for @onboarding_when_source.
  ///
  /// In en, this message translates to:
  /// **'Scroll each wheel, just like your iPhone clock.'**
  String get onboarding_when_source;

  /// No description provided for @onboarding_when_button.
  ///
  /// In en, this message translates to:
  /// **'Write my first message'**
  String get onboarding_when_button;

  /// No description provided for @onboarding_writing_title.
  ///
  /// In en, this message translates to:
  /// **'Writing your *first message*'**
  String get onboarding_writing_title;

  /// No description provided for @onboarding_writing_sub.
  ///
  /// In en, this message translates to:
  /// **'Actually reading what you wrote. Unlike most group chats.'**
  String get onboarding_writing_sub;

  /// No description provided for @onboarding_writing_noted.
  ///
  /// In en, this message translates to:
  /// **'{topic}, noted'**
  String onboarding_writing_noted(String topic);

  /// No description provided for @onboarding_writing_kept.
  ///
  /// In en, this message translates to:
  /// **'\"{words}\", kept'**
  String onboarding_writing_kept(String words);

  /// No description provided for @onboarding_writing_voice.
  ///
  /// In en, this message translates to:
  /// **'Recording in {voice}\'s voice'**
  String onboarding_writing_voice(String voice);

  /// No description provided for @onboarding_writing_promise_label.
  ///
  /// In en, this message translates to:
  /// **'While you wait, one small promise'**
  String get onboarding_writing_promise_label;

  /// No description provided for @onboarding_writing_promise.
  ///
  /// In en, this message translates to:
  /// **'\"When Eala talks, I get up.\"'**
  String get onboarding_writing_promise;

  /// No description provided for @onboarding_writing_hold.
  ///
  /// In en, this message translates to:
  /// **'Hold to promise'**
  String get onboarding_writing_hold;

  /// No description provided for @onboarding_writing_promised.
  ///
  /// In en, this message translates to:
  /// **'Promised.'**
  String get onboarding_writing_promised;

  /// No description provided for @onboarding_writing_source.
  ///
  /// In en, this message translates to:
  /// **'Hold for 2 seconds. Saying it makes it real.'**
  String get onboarding_writing_source;

  /// No description provided for @onboarding_hear_date.
  ///
  /// In en, this message translates to:
  /// **'Your first message · {day}, {time}'**
  String onboarding_hear_date(String day, String time);

  /// No description provided for @onboarding_hear_play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get onboarding_hear_play;

  /// No description provided for @onboarding_hear_pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get onboarding_hear_pause;

  /// No description provided for @onboarding_hear_again.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get onboarding_hear_again;

  /// No description provided for @onboarding_hear_rest.
  ///
  /// In en, this message translates to:
  /// **'The rest is waiting for your alarm.'**
  String get onboarding_hear_rest;

  /// No description provided for @onboarding_hear_button.
  ///
  /// In en, this message translates to:
  /// **'Make it my alarm'**
  String get onboarding_hear_button;

  /// No description provided for @onboarding_alarm_kicker.
  ///
  /// In en, this message translates to:
  /// **'One quick yes'**
  String get onboarding_alarm_kicker;

  /// No description provided for @onboarding_alarm_title.
  ///
  /// In en, this message translates to:
  /// **'Your iPhone has *trust issues.*'**
  String get onboarding_alarm_title;

  /// No description provided for @onboarding_alarm_sub.
  ///
  /// In en, this message translates to:
  /// **'Allow alarms so Eala rings through Silent and Focus.'**
  String get onboarding_alarm_sub;

  /// No description provided for @onboarding_alarm_silent.
  ///
  /// In en, this message translates to:
  /// **'Silent mode'**
  String get onboarding_alarm_silent;

  /// No description provided for @onboarding_alarm_yours.
  ///
  /// In en, this message translates to:
  /// **'Your {time} alarm'**
  String onboarding_alarm_yours(String time);

  /// No description provided for @onboarding_alarm_rings.
  ///
  /// In en, this message translates to:
  /// **'Still rings'**
  String get onboarding_alarm_rings;

  /// No description provided for @onboarding_alarm_cant.
  ///
  /// In en, this message translates to:
  /// **'Can\'t ring'**
  String get onboarding_alarm_cant;

  /// No description provided for @onboarding_alarm_denied.
  ///
  /// In en, this message translates to:
  /// **'Eala can\'t ring without this. You can turn it on anytime in Settings.'**
  String get onboarding_alarm_denied;

  /// No description provided for @onboarding_alarm_failed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t set your alarm.'**
  String get onboarding_alarm_failed;

  /// No description provided for @onboarding_notify_kicker.
  ///
  /// In en, this message translates to:
  /// **'No surprise charges'**
  String get onboarding_notify_kicker;

  /// No description provided for @onboarding_notify_title.
  ///
  /// In en, this message translates to:
  /// **'We\'ll warn you *before* we charge you.'**
  String get onboarding_notify_title;

  /// No description provided for @onboarding_notify_sub.
  ///
  /// In en, this message translates to:
  /// **'A radical idea for a subscription app, apparently.'**
  String get onboarding_notify_sub;

  /// No description provided for @onboarding_notify_day.
  ///
  /// In en, this message translates to:
  /// **'Day 2'**
  String get onboarding_notify_day;

  /// No description provided for @onboarding_notify_text.
  ///
  /// In en, this message translates to:
  /// **'Trial ends tomorrow. Keep it, or cancel in two taps.'**
  String get onboarding_notify_text;

  /// No description provided for @onboarding_notify_button.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get onboarding_notify_button;

  /// No description provided for @onboarding_paywall_title.
  ///
  /// In en, this message translates to:
  /// **'Your {time} alarm is *ready.* Keep it?'**
  String onboarding_paywall_title(String time);

  /// No description provided for @onboarding_paywall_f1.
  ///
  /// In en, this message translates to:
  /// **'A new message every time'**
  String get onboarding_paywall_f1;

  /// No description provided for @onboarding_paywall_f1_note.
  ///
  /// In en, this message translates to:
  /// **'Written for your goal. Never repeated.'**
  String get onboarding_paywall_f1_note;

  /// No description provided for @onboarding_paywall_f2.
  ///
  /// In en, this message translates to:
  /// **'{voices} voices, {tones} tones'**
  String onboarding_paywall_f2(int voices, int tones);

  /// No description provided for @onboarding_paywall_f2_note.
  ///
  /// In en, this message translates to:
  /// **'Gentle friend or tough coach.'**
  String get onboarding_paywall_f2_note;

  /// No description provided for @onboarding_paywall_f3.
  ///
  /// In en, this message translates to:
  /// **'Rings through Silent and Focus'**
  String get onboarding_paywall_f3;

  /// No description provided for @onboarding_paywall_f3_note.
  ///
  /// In en, this message translates to:
  /// **'Even with the app closed.'**
  String get onboarding_paywall_f3_note;

  /// No description provided for @onboarding_paywall_f4.
  ///
  /// In en, this message translates to:
  /// **'Up to 3 alarms'**
  String get onboarding_paywall_f4;

  /// No description provided for @onboarding_paywall_f4_note.
  ///
  /// In en, this message translates to:
  /// **'Different times on different days.'**
  String get onboarding_paywall_f4_note;

  /// No description provided for @onboarding_paywall_f5.
  ///
  /// In en, this message translates to:
  /// **'Missed it? It waits'**
  String get onboarding_paywall_f5;

  /// No description provided for @onboarding_paywall_f5_note.
  ///
  /// In en, this message translates to:
  /// **'Your message is kept for 24 hours.'**
  String get onboarding_paywall_f5_note;

  /// No description provided for @onboarding_paywall_f6.
  ///
  /// In en, this message translates to:
  /// **'Your journey, kept'**
  String get onboarding_paywall_f6;

  /// No description provided for @onboarding_paywall_f6_note.
  ///
  /// In en, this message translates to:
  /// **'Every win and setback, in one place.'**
  String get onboarding_paywall_f6_note;

  /// No description provided for @onboarding_paywall_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get onboarding_paywall_monthly;

  /// No description provided for @onboarding_paywall_monthly_price.
  ///
  /// In en, this message translates to:
  /// **'\$9.99/mo'**
  String get onboarding_paywall_monthly_price;

  /// No description provided for @onboarding_paywall_annual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get onboarding_paywall_annual;

  /// No description provided for @onboarding_paywall_annual_price.
  ///
  /// In en, this message translates to:
  /// **'\$1.54/week'**
  String get onboarding_paywall_annual_price;

  /// No description provided for @onboarding_paywall_free_days.
  ///
  /// In en, this message translates to:
  /// **'3 days free'**
  String get onboarding_paywall_free_days;

  /// No description provided for @onboarding_paywall_start_trial.
  ///
  /// In en, this message translates to:
  /// **'Start my 3 free days'**
  String get onboarding_paywall_start_trial;

  /// No description provided for @onboarding_paywall_subscribe_monthly.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for \$9.99/month'**
  String get onboarding_paywall_subscribe_monthly;

  /// No description provided for @onboarding_paywall_note_annual.
  ///
  /// In en, this message translates to:
  /// **'3 days free, then \$79.99 a year'**
  String get onboarding_paywall_note_annual;

  /// No description provided for @onboarding_paywall_note_monthly.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly. Cancel anytime in Settings.'**
  String get onboarding_paywall_note_monthly;

  /// No description provided for @onboarding_offer_kicker.
  ///
  /// In en, this message translates to:
  /// **'Before you go'**
  String get onboarding_offer_kicker;

  /// No description provided for @onboarding_offer_title.
  ///
  /// In en, this message translates to:
  /// **'Fine. Here\'s the *honest discount.*'**
  String get onboarding_offer_title;

  /// No description provided for @onboarding_offer_was.
  ///
  /// In en, this message translates to:
  /// **'\$79.99/year'**
  String get onboarding_offer_was;

  /// No description provided for @onboarding_offer_now.
  ///
  /// In en, this message translates to:
  /// **'\$47.99'**
  String get onboarding_offer_now;

  /// No description provided for @onboarding_offer_per.
  ///
  /// In en, this message translates to:
  /// **'per year · \$0.92 a week · price never goes up'**
  String get onboarding_offer_per;

  /// No description provided for @onboarding_offer_button.
  ///
  /// In en, this message translates to:
  /// **'Start 3 free days at \$47.99'**
  String get onboarding_offer_button;

  /// No description provided for @onboarding_offer_no.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get onboarding_offer_no;

  /// No description provided for @onboarding_offer_note.
  ///
  /// In en, this message translates to:
  /// **'Then \$47.99/year. Cancel anytime.'**
  String get onboarding_offer_note;

  /// No description provided for @onboarding_done_kicker.
  ///
  /// In en, this message translates to:
  /// **'You\'re in'**
  String get onboarding_done_kicker;

  /// No description provided for @onboarding_done_title.
  ///
  /// In en, this message translates to:
  /// **'See you at *{time}*.'**
  String onboarding_done_title(String time);

  /// No description provided for @onboarding_done_sub.
  ///
  /// In en, this message translates to:
  /// **'Now go to sleep. Seriously.'**
  String get onboarding_done_sub;

  /// No description provided for @onboarding_done_keep.
  ///
  /// In en, this message translates to:
  /// **'Keep your alarm safe on every phone'**
  String get onboarding_done_keep;

  /// No description provided for @onboarding_finish_failed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get onboarding_finish_failed;

  /// Onboarding Writing: the goal could not be saved
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your goal. Check your connection.'**
  String get onboarding_save_failed;

  /// No description provided for @onboarding_sign_in_apple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get onboarding_sign_in_apple;

  /// No description provided for @onboarding_sign_in_google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get onboarding_sign_in_google;

  /// No description provided for @onboarding_sign_in_or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get onboarding_sign_in_or;

  /// No description provided for @onboarding_sign_in_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get onboarding_sign_in_email;

  /// No description provided for @onboarding_sign_in_email_hint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get onboarding_sign_in_email_hint;

  /// No description provided for @onboarding_sign_in_email_button.
  ///
  /// In en, this message translates to:
  /// **'Email me a sign-in link'**
  String get onboarding_sign_in_email_button;

  /// No description provided for @onboarding_snooze_button.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get onboarding_snooze_button;

  /// No description provided for @onboarding_snooze_lost.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String onboarding_snooze_lost(int minutes);

  /// No description provided for @onboarding_snooze_min_unit.
  ///
  /// In en, this message translates to:
  /// **' min'**
  String get onboarding_snooze_min_unit;

  /// No description provided for @onboarding_year_hours_unit.
  ///
  /// In en, this message translates to:
  /// **' h'**
  String get onboarding_year_hours_unit;

  /// No description provided for @onboarding_year_days_unit.
  ///
  /// In en, this message translates to:
  /// **' days'**
  String get onboarding_year_days_unit;

  /// No description provided for @onboarding_why_beeps.
  ///
  /// In en, this message translates to:
  /// **'just beeps'**
  String get onboarding_why_beeps;

  /// No description provided for @onboarding_why_speaks.
  ///
  /// In en, this message translates to:
  /// **'speaks *your why*'**
  String get onboarding_why_speaks;

  /// No description provided for @onboarding_why_card.
  ///
  /// In en, this message translates to:
  /// **'An Eala alarm at 6:30 AM, every day, for a goal'**
  String get onboarding_why_card;

  /// No description provided for @onboarding_why_am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get onboarding_why_am;

  /// No description provided for @onboarding_goal_title.
  ///
  /// In en, this message translates to:
  /// **'What\'s your goal *about?*'**
  String get onboarding_goal_title;

  /// No description provided for @onboarding_goal_sub.
  ///
  /// In en, this message translates to:
  /// **'Pick one. Overachievers can add more later.'**
  String get onboarding_goal_sub;

  /// No description provided for @onboarding_name_label.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get onboarding_name_label;

  /// No description provided for @onboarding_voice_title.
  ///
  /// In en, this message translates to:
  /// **'Who\'s waking you *up?*'**
  String get onboarding_voice_title;

  /// No description provided for @onboarding_words_title.
  ///
  /// In en, this message translates to:
  /// **'What exactly do you *want?*'**
  String get onboarding_words_title;

  /// No description provided for @onboarding_words_sub.
  ///
  /// In en, this message translates to:
  /// **'Say it in a sentence or two.'**
  String get onboarding_words_sub;

  /// No description provided for @onboarding_words_label.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get onboarding_words_label;

  /// No description provided for @onboarding_reason_kicker.
  ///
  /// In en, this message translates to:
  /// **'The important one'**
  String get onboarding_reason_kicker;

  /// No description provided for @onboarding_reason_title.
  ///
  /// In en, this message translates to:
  /// **'Why does it *matter* to you?'**
  String get onboarding_reason_title;

  /// No description provided for @onboarding_reason_sub.
  ///
  /// In en, this message translates to:
  /// **'Eala says this when you want five more minutes.'**
  String get onboarding_reason_sub;

  /// No description provided for @onboarding_reason_label.
  ///
  /// In en, this message translates to:
  /// **'Your reason'**
  String get onboarding_reason_label;

  /// No description provided for @onboarding_write_hint.
  ///
  /// In en, this message translates to:
  /// **'Type it, or tap the mic'**
  String get onboarding_write_hint;

  /// No description provided for @onboarding_write_starters.
  ///
  /// In en, this message translates to:
  /// **'Or start from one of these'**
  String get onboarding_write_starters;

  /// No description provided for @onboarding_alarm_card.
  ///
  /// In en, this message translates to:
  /// **'Even with Silent mode on, your alarm still rings'**
  String get onboarding_alarm_card;

  /// No description provided for @onboarding_notify_app.
  ///
  /// In en, this message translates to:
  /// **'Eala'**
  String get onboarding_notify_app;

  /// No description provided for @onboarding_done_title_named.
  ///
  /// In en, this message translates to:
  /// **'See you at *{time}*, {name}.'**
  String onboarding_done_title_named(String time, String name);

  /// No description provided for @onboarding_writing_progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get onboarding_writing_progress;

  /// No description provided for @onboarding_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get onboarding_today;

  /// No description provided for @onboarding_hear_tweak.
  ///
  /// In en, this message translates to:
  /// **'Tweak it'**
  String get onboarding_hear_tweak;

  /// No description provided for @onboarding_paywall_f7.
  ///
  /// In en, this message translates to:
  /// **'100 messages a month'**
  String get onboarding_paywall_f7;

  /// No description provided for @onboarding_paywall_f7_note.
  ///
  /// In en, this message translates to:
  /// **'More than you\'ll need.'**
  String get onboarding_paywall_f7_note;

  /// No description provided for @onboarding_paywall_restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get onboarding_paywall_restore;

  /// No description provided for @onboarding_preview_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop {name}'**
  String onboarding_preview_stop(String name);

  /// No description provided for @onboarding_preview_hear.
  ///
  /// In en, this message translates to:
  /// **'Hear {name}'**
  String onboarding_preview_hear(String name);

  /// No description provided for @onboarding_write_mic.
  ///
  /// In en, this message translates to:
  /// **'Say it out loud'**
  String get onboarding_write_mic;

  /// No description provided for @onboarding_hear_position.
  ///
  /// In en, this message translates to:
  /// **'Message position'**
  String get onboarding_hear_position;

  /// No description provided for @onboarding_slide_to_stop.
  ///
  /// In en, this message translates to:
  /// **'Slide to stop'**
  String get onboarding_slide_to_stop;

  /// No description provided for @journey_title.
  ///
  /// In en, this message translates to:
  /// **'Your Journey'**
  String get journey_title;

  /// No description provided for @journey_view_history.
  ///
  /// In en, this message translates to:
  /// **'View history'**
  String get journey_view_history;

  /// No description provided for @journey_first_update.
  ///
  /// In en, this message translates to:
  /// **'Add your first update'**
  String get journey_first_update;

  /// No description provided for @journey_add_update.
  ///
  /// In en, this message translates to:
  /// **'Add update'**
  String get journey_add_update;

  /// No description provided for @journey_latest.
  ///
  /// In en, this message translates to:
  /// **'Latest update · {date}'**
  String journey_latest(String date);

  /// No description provided for @journey_empty_question.
  ///
  /// In en, this message translates to:
  /// **'What’s changed since you set this goal?'**
  String get journey_empty_question;

  /// No description provided for @journey_began.
  ///
  /// In en, this message translates to:
  /// **'Your journey began on {date}.'**
  String journey_began(String date);

  /// No description provided for @journey_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get journey_today;

  /// No description provided for @journey_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get journey_yesterday;

  /// No description provided for @journey_item_semantics.
  ///
  /// In en, this message translates to:
  /// **'{day}: {text}. Edit.'**
  String journey_item_semantics(String day, String text);

  /// No description provided for @update_sheet_new.
  ///
  /// In en, this message translates to:
  /// **'What’s changed?'**
  String get update_sheet_new;

  /// No description provided for @update_sheet_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit update'**
  String get update_sheet_edit;

  /// No description provided for @update_hint.
  ///
  /// In en, this message translates to:
  /// **'Something you achieved, learned, or struggled with…'**
  String get update_hint;

  /// No description provided for @update_feel.
  ///
  /// In en, this message translates to:
  /// **'How do you feel?'**
  String get update_feel;

  /// No description provided for @update_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get update_save;

  /// No description provided for @update_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete update'**
  String get update_delete;

  /// No description provided for @update_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete this update?'**
  String get update_delete_title;

  /// No description provided for @update_delete_message.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from Your Journey.'**
  String get update_delete_message;

  /// No description provided for @journey_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your update. Check your connection and try again.'**
  String get journey_save_failed;

  /// No description provided for @journey_delete_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete this update. Check your connection and try again.'**
  String get journey_delete_failed;

  /// No description provided for @reason_delete_updates.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Its update will be deleted too.} other{Its {count} updates will be deleted too.}}'**
  String reason_delete_updates(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
