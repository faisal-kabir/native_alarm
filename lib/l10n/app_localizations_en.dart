// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_name => 'Eala';

  @override
  String get common_allow => 'Allow';

  @override
  String get common_not_now => 'Not now';

  @override
  String get common_continue => 'Continue';

  @override
  String get common_back => 'Back';

  @override
  String get common_progress => 'Progress';

  @override
  String get common_try_again => 'Try again';

  @override
  String get alarm_permission_title => 'Permission needed';

  @override
  String get alarm_permission_notifications =>
      'Allow notifications so the alarm can alert you.';

  @override
  String get alarm_permission_full_screen =>
      'Allow full-screen alarms so the alarm screen can appear over the lock screen.';

  @override
  String get alarm_permission_overlay =>
      'Allow \"Display over other apps\" so the alarm screen can open while you are using the phone.';

  @override
  String get alarm_permission_exact_alarm =>
      'Allow exact alarms so the alarm rings on time.';

  @override
  String get tab_alarms => 'Alarms';

  @override
  String get tab_reasons => 'Goals';

  @override
  String get tab_settings => 'Settings';

  @override
  String get my_alarms_title => 'My Alarms';

  @override
  String get alarm_ringing_fallback_title => 'Alarm';

  @override
  String alarm_ringing_snooze(int minutes) {
    return 'Snooze for $minutes min';
  }

  @override
  String alarm_ringing_snoozed(int minutes) {
    return 'Alarm snoozed for $minutes minutes';
  }

  @override
  String get alarm_ringing_stop => 'Stop';

  @override
  String get message_load_failed => 'Couldn’t load this message.';

  @override
  String get message_ringing_title => 'Alarm ringing';

  @override
  String get message_ringing_body => 'Play your message, or dismiss the alarm.';

  @override
  String get message_dismiss => 'Dismiss';

  @override
  String get message_play => 'Play message';

  @override
  String get message_status_playing => 'Playing';

  @override
  String get message_status_paused => 'Paused';

  @override
  String get message_status_ready => 'Ready';

  @override
  String get message_tap_to_play => 'Tap to play message';

  @override
  String get my_alarms_your_alarms => 'Your alarms';

  @override
  String slot_meter_label(int count) {
    return 'Up to $count';
  }

  @override
  String my_alarms_slot_meter_semantics(int count) {
    return 'Up to $count alarms';
  }

  @override
  String get my_alarms_thought_semantics => 'Today\'s thought';

  @override
  String get my_alarms_add_first_alarm_title => 'Set your first alarm';

  @override
  String get my_alarms_add_first_alarm_subtitle => 'Pick a time and a goal.';

  @override
  String get my_alarms_add_alarm => 'Add alarm';

  @override
  String get reasons_title => 'My Goals';

  @override
  String get reasons_all_goals => 'All goals';

  @override
  String reasons_slot_meter_semantics(int count) {
    return 'Up to $count goals';
  }

  @override
  String get reasons_guide_title => 'How goals work';

  @override
  String reasons_guide_message(int goals, int alarms) {
    return 'A goal is what you want, and why. It’s what you wake up to.\nSave up to $goals goals. Up to $alarms can be on alarms.\nHave $goals? Delete one to add a new one.';
  }

  @override
  String reasons_full_title(int count) {
    return 'You have $count goals';
  }

  @override
  String get reasons_full_message =>
      'That’s the most you can save. Delete one to add a new one.\nOpen a goal, tap ••• and choose Delete.';

  @override
  String get common_got_it => 'Got it';

  @override
  String get reason_ready_done => 'Done';

  @override
  String get reasons_add_first_title => 'Add your first Goal';

  @override
  String get reasons_add_first_subtitle => 'The why behind your day.';

  @override
  String get reasons_add_label => 'New Goal';

  @override
  String reason_row_subtitle(String voice, String tone) {
    return '$voice · $tone';
  }

  @override
  String reason_row_semantics(
    String name,
    String voice,
    String tone,
    String note,
  ) {
    return '$name. $voice’s voice, $tone tone.$note';
  }

  @override
  String get create_reason_area_title => 'What\'s your goal *about?*';

  @override
  String get common_list_error =>
      'Couldn’t load the list. Check your connection and try again.';

  @override
  String get common_list_empty => 'Nothing to choose from yet.';

  @override
  String get create_reason_topic_semantics => 'Search or type your own';

  @override
  String get create_reason_topic_more => 'More';

  @override
  String get create_reason_topic_clear => 'Clear';

  @override
  String get create_reason_purpose_hint => 'In your own words';

  @override
  String get create_reason_suggestions_label => 'Or start from one of these';

  @override
  String get suggestions_more_ideas => 'More ideas';

  @override
  String get suggestions_more_ideas_semantics => 'Show more ideas';

  @override
  String get suggestions_load_failed => 'Couldn’t load ideas.';

  @override
  String get create_reason_matter_hint => 'This matters to me because…';

  @override
  String get common_skip_for_now => 'Skip for now';

  @override
  String get create_reason_sound_semantics => 'Sound';

  @override
  String get create_reason_example => 'Example';

  @override
  String get create_reason_length => 'Length';

  @override
  String get create_reason_length_30 => 'Short';

  @override
  String get create_reason_length_30_note => 'A line to get you upright.';

  @override
  String get create_reason_length_45 => 'Standard';

  @override
  String get create_reason_length_45_note => 'A full thought, not a ramble.';

  @override
  String get create_reason_create => 'Create Goal';

  @override
  String seconds_short(int seconds) {
    return '$seconds sec';
  }

  @override
  String get reason_ready_title => 'Your goal is *ready*.';

  @override
  String get reason_ready_announcement => 'Your goal is ready.';

  @override
  String get reason_ready_topic => 'Wake up for';

  @override
  String get reason_ready_goal => 'Goal';

  @override
  String get reason_ready_why => 'Why';

  @override
  String get reason_ready_voice => 'Voice';

  @override
  String get reason_ready_tone => 'Tone';

  @override
  String get reason_ready_use_with_alarm => 'Use with alarm';

  @override
  String get reason_ready_save_for_later => 'Save for later';

  @override
  String get reason_name_hint => 'Name this goal';

  @override
  String get reason_name_label => 'Goal name';

  @override
  String get reason_name_save => 'Save name';

  @override
  String get reason_save_failed =>
      'Couldn’t save your goal. Check your connection and try again.';

  @override
  String get reason_rename_failed =>
      'Couldn’t rename it. Check your connection and try again.';

  @override
  String get common_saving => 'Saving…';

  @override
  String voice_play(String name) {
    return 'Hear $name';
  }

  @override
  String voice_stop(String name) {
    return 'Stop $name';
  }

  @override
  String voice_group_semantics(String group) {
    return '$group voices';
  }

  @override
  String get voice_play_failed =>
      'Couldn’t play this voice. Check your connection and try again.';

  @override
  String get list_separator => ' · ';

  @override
  String get dictation_start => 'Say it out loud';

  @override
  String get dictation_discard => 'Discard what you said';

  @override
  String get dictation_stop => 'Stop and use what you said';

  @override
  String get dictation_listening => 'Listening… say it however it comes out.';

  @override
  String get dictation_unavailable =>
      'Voice input isn’t available. Allow the microphone and speech recognition for Eala in Settings.';

  @override
  String text_counter(int count, int max) {
    return '$count/$max';
  }

  @override
  String get reason_alarm_on_note => ' Played by an alarm.';

  @override
  String get reason_alarm_off_note => ' Its alarm is off.';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_set_your_name => 'Set your name';

  @override
  String get settings_not_signed_in => 'Not signed in';

  @override
  String settings_profile_semantics(String name, String subtitle) {
    return '$name. $subtitle';
  }

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_notify_billing => 'Trial & billing';

  @override
  String get settings_notify_alarms => 'Alarm reminders';

  @override
  String get settings_notify_quotes => 'Thoughts for the day';

  @override
  String get settings_notifications_note =>
      'These settings don’t affect your alarms.';

  @override
  String get settings_subscription => 'Subscription';

  @override
  String get settings_plan_free => 'Free';

  @override
  String get settings_support => 'Support';

  @override
  String get settings_help => 'Help & Support';

  @override
  String get settings_faq => 'FAQ';

  @override
  String get settings_request_feature => 'Request a feature';

  @override
  String get settings_leave_review => 'Leave a review';

  @override
  String get settings_legal => 'Legal';

  @override
  String get settings_privacy => 'Privacy Policy';

  @override
  String get settings_terms => 'Terms of Use';

  @override
  String get settings_account => 'Account';

  @override
  String get settings_sign_in => 'Sign In';

  @override
  String get settings_sign_out => 'Sign Out';

  @override
  String get settings_signed_in_apple => 'Signed in with Apple';

  @override
  String get settings_signed_in_google => 'Signed in with Google';

  @override
  String get settings_signed_in_device => 'Signed in on this device';

  @override
  String get settings_sign_in_note =>
      'Keep your goals, alarms and Premium if you delete the app or switch phones.';

  @override
  String get account_profile_title => 'Profile';

  @override
  String get account_profile_back => 'Settings';

  @override
  String get account_save => 'Save';

  @override
  String get account_your_name => 'Your name';

  @override
  String get account_name_hint => 'Your first name';

  @override
  String get account_name_semantics => 'First name';

  @override
  String get account_section => 'Account';

  @override
  String get account_signed_in_with => 'Signed in with';

  @override
  String get account_provider_apple => 'Apple';

  @override
  String get account_provider_google => 'Google';

  @override
  String get account_provider_device => 'This device';

  @override
  String get account_sign_out_title => 'Sign out of Eala?';

  @override
  String get account_sign_out_message =>
      'Your goals stay with your account. Sign back in any time to pick up where you left off.';

  @override
  String get account_sign_in_title => 'Keep your goals safe';

  @override
  String get account_sign_in_subtitle => 'So they follow you to any phone.';

  @override
  String get account_sign_in_apple => 'Sign in with Apple';

  @override
  String get account_sign_in_google => 'Sign in with Google';

  @override
  String get account_sign_in_failed =>
      'Couldn’t sign in. Check your connection and try again.';

  @override
  String get account_sign_out_failed =>
      'Couldn’t sign out. Check your connection and try again.';

  @override
  String get account_name_failed =>
      'Couldn’t save your name. Check your connection and try again.';

  @override
  String get settings_delete_account => 'Delete account';

  @override
  String settings_version(String name, String version, String build) {
    return '$name $version ($build)';
  }

  @override
  String get common_close => 'Close';

  @override
  String get common_add => 'Add';

  @override
  String get sheet_no_changes => 'No Changes';

  @override
  String get sheet_use_this => 'Use This';

  @override
  String get sheet_remove => 'Remove';

  @override
  String sheet_use_choice(String name) {
    return 'Use $name';
  }

  @override
  String get reason_detail_back => 'Goals';

  @override
  String get reason_detail_about => 'What it\'s about';

  @override
  String get reason_detail_speaks => 'How it speaks';

  @override
  String get reason_detail_alarm => 'Alarm';

  @override
  String get reason_detail_no_alarm => 'Not in an alarm yet.';

  @override
  String get reason_detail_area => 'Area of life';

  @override
  String get reason_detail_purpose => 'Goal';

  @override
  String get reason_detail_why => 'Why';

  @override
  String get reason_detail_tone => 'Tone';

  @override
  String get reason_detail_voice => 'Voice';

  @override
  String get reason_detail_length => 'Length';

  @override
  String reason_detail_length_value(String name, int seconds) {
    return '$name · ${seconds}s';
  }

  @override
  String reason_detail_use_length(String name, int seconds) {
    return 'Use $name · $seconds sec';
  }

  @override
  String reason_detail_row_semantics(
    String label,
    String value,
    String changed,
  ) {
    return '$label: $value.$changed Change';
  }

  @override
  String get reason_detail_changed_note => ' Changed, not saved.';

  @override
  String get reason_detail_save => 'Save Changes';

  @override
  String get reason_detail_discard => 'Discard';

  @override
  String get reason_detail_caption =>
      'Changes will apply from your next new message.';

  @override
  String get reason_detail_discard_title => 'Discard changes?';

  @override
  String get reason_detail_discard_message => 'This goal stays as it is now.';

  @override
  String get reason_detail_keep_editing => 'Keep Editing';

  @override
  String get reason_detail_save_failed =>
      'Couldn’t save your changes. Check your connection and try again.';

  @override
  String get common_more_below => 'More below';

  @override
  String get reason_detail_area_sheet => 'What part of life is this for?';

  @override
  String get reason_detail_keep_area => 'Keep This Area';

  @override
  String get reason_detail_purpose_sheet => 'What are you working toward?';

  @override
  String get reason_detail_why_sheet => 'Why does it matter to you?';

  @override
  String get reason_detail_purpose_short =>
      'A few more words, so we can write for you.';

  @override
  String get reason_detail_why_short => 'A little more, if you can.';

  @override
  String get reason_detail_length_sheet => 'How long should it speak?';

  @override
  String get reason_detail_more => 'More';

  @override
  String get reason_detail_connect_alarm => 'Connect an alarm';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_delete => 'Delete';

  @override
  String get reason_actions_use_with_alarm => 'Use with an alarm';

  @override
  String get reason_actions_delete => 'Delete Goal';

  @override
  String reason_delete_title(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get reason_delete_message => 'This can’t be undone.';

  @override
  String get reason_delete_alarm_message =>
      'Its alarm will be deleted too. Every alarm needs a goal.';

  @override
  String get reason_delete_failed =>
      'Couldn’t delete this goal. Check your connection and try again.';

  @override
  String get common_ok => 'OK';

  @override
  String get create_alarm_title => 'Add Alarm';

  @override
  String get create_alarm_section => 'What you’ll hear';

  @override
  String get create_alarm_choose_reason => 'Choose a goal';

  @override
  String get create_alarm_add_reason => 'Add a goal';

  @override
  String get create_alarm_reason_hint => 'What should Eala say?';

  @override
  String get create_alarm_choose => 'Choose';

  @override
  String get create_alarm_change => 'Change';

  @override
  String get create_alarm_soundtrack => 'Soundtrack';

  @override
  String get create_alarm_alarm_sound => 'Alarm sound';

  @override
  String get create_alarm_ring_again => 'Ring again if I’m not up';

  @override
  String get create_alarm_again_off => 'Off';

  @override
  String get create_alarm_again_once => 'Once';

  @override
  String get create_alarm_again_twice => 'Twice';

  @override
  String create_alarm_again_note_0(String count) {
    return 'Rings $count. Stopping it ends it.';
  }

  @override
  String create_alarm_again_note_1(String count) {
    return '$count, 5 minutes later.';
  }

  @override
  String create_alarm_again_note_2(String count) {
    return '$count, 5 minutes apart.';
  }

  @override
  String get create_alarm_again_count_0 => 'once';

  @override
  String get create_alarm_again_count_1 => '1 more ring';

  @override
  String get create_alarm_again_count_2 => '2 more rings';

  @override
  String get create_alarm_enabled => 'Enabled';

  @override
  String get create_alarm_blocked_title => 'This alarm won’t ring';

  @override
  String get create_alarm_blocked_action => 'Enable Alarm Access';

  @override
  String get create_alarm_save => 'Save Alarm';

  @override
  String get create_alarm_edit_title => 'Edit Alarm';

  @override
  String get create_alarm_save_changes => 'Save Changes';

  @override
  String get create_alarm_delete => 'Delete Alarm';

  @override
  String get create_alarm_save_failed => 'Couldn’t save the alarm. Try again.';

  @override
  String get create_alarm_limit_title => 'Alarm limit';

  @override
  String create_alarm_limit_note(int count) {
    return 'You can have up to $count alarms.';
  }

  @override
  String get create_alarm_add_time => 'Add another time';

  @override
  String get create_alarm_hint_once => 'Rings once · tap days to repeat';

  @override
  String create_alarm_moved(String day, String time) {
    return '$day moved from $time';
  }

  @override
  String create_alarm_day_away(String day, String time) {
    return '$day, rings at $time. Move it here';
  }

  @override
  String create_alarm_card_semantics(String time, String repeat, String hint) {
    return '$time, $repeat. $hint';
  }

  @override
  String get create_alarm_close_clock => 'Close the clock';

  @override
  String get create_alarm_open_clock => 'Change the time';

  @override
  String get create_alarm_hour => 'Hour';

  @override
  String get create_alarm_minute => 'Minute';

  @override
  String get create_alarm_meridiem => 'AM or PM';

  @override
  String get repeat_once => 'Once';

  @override
  String get repeat_every_day => 'Every day';

  @override
  String get repeat_weekdays => 'Weekdays';

  @override
  String get repeat_weekends => 'Weekends';

  @override
  String repeat_every_single(String day) {
    return 'Every $day';
  }

  @override
  String repeat_every_except(String days) {
    return 'Every day except $days';
  }

  @override
  String get day_short => 'Sun,Mon,Tue,Wed,Thu,Fri,Sat';

  @override
  String get day_names =>
      'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday';

  @override
  String get reason_picker_title => 'What should wake you up?';

  @override
  String get reason_picker_subtitle => 'Each alarm plays one goal.';

  @override
  String get reason_picker_all_taken => 'Every goal already has an alarm.';

  @override
  String get reason_picker_select => 'Select Goal';

  @override
  String get reason_picker_new => 'New Goal';

  @override
  String get reason_picker_none => 'You don’t have any goals yet.';

  @override
  String get soundtrack_sheet_subtitle =>
      'Music that plays behind your message.';

  @override
  String get soundtrack_sheet_select => 'Select Soundtrack';

  @override
  String get alarm_sound_sheet_subtitle => 'Tap play to hear it.';

  @override
  String get alarm_sound_sheet_select => 'Select Sound';

  @override
  String my_alarms_alarm_semantics(
    String time,
    String repeat,
    String reason,
    String status,
  ) {
    return '$time, $repeat. $reason. $status';
  }

  @override
  String get my_alarms_next_alarm => 'Next alarm';

  @override
  String slot_meter_used(int used, int total) {
    return '$used of $total';
  }

  @override
  String my_alarms_next_ring(String when) {
    return 'Next ring · $when';
  }

  @override
  String get my_alarms_tomorrow => 'Tomorrow';

  @override
  String get my_alarms_off => 'Off';

  @override
  String get my_alarms_all_alarms => 'All alarms';

  @override
  String my_alarms_rings_once(String when) {
    return 'Rings $when · once';
  }

  @override
  String my_alarms_in_minutes(int n) {
    return 'in $n min';
  }

  @override
  String my_alarms_in_hours(int h) {
    return 'in $h hr';
  }

  @override
  String my_alarms_in_hours_minutes(int h, int m) {
    return 'in $h hr $m min';
  }

  @override
  String get my_alarms_blocked => 'Won’t ring · Alarm access is off';

  @override
  String get my_alarms_blocked_semantics =>
      'This alarm won’t ring. Alarm access is off.';

  @override
  String my_alarms_switch_semantics(String time) {
    return 'Alarm at $time';
  }

  @override
  String get my_alarms_access_title => 'Alarm access is off';

  @override
  String get my_alarms_delete_title => 'Delete this alarm?';

  @override
  String get my_alarms_delete_message => 'Your goal stays in My Goals.';

  @override
  String my_alarms_delete_semantics(String time) {
    return 'Delete alarm at $time';
  }

  @override
  String get my_alarms_delete_failed =>
      'Couldn’t delete the alarm. Check your connection and try again.';

  @override
  String get my_alarms_toggle_failed => 'Couldn’t change the alarm. Try again.';

  @override
  String get day_letters => 'S,M,T,W,T,F,S';

  @override
  String get onboarding_hook_title => 'Why do you get up in the *morning?*';

  @override
  String get onboarding_hook_sub => 'Your alarm has never asked. We will.';

  @override
  String get onboarding_get_started => 'Get started';

  @override
  String get onboarding_have_account => 'I already have an account';

  @override
  String get onboarding_sign_in_kicker => 'Welcome back';

  @override
  String get onboarding_sign_in_title => 'Pick up where you *left off.*';

  @override
  String get onboarding_sign_in_sub =>
      'Your goals, voices and alarms are waiting. They didn\'t snooze.';

  @override
  String get onboarding_sign_in_new => 'New here? Start from the top';

  @override
  String get onboarding_mirror_kicker => 'Be honest';

  @override
  String get onboarding_mirror_title => 'How do your mornings usually go?';

  @override
  String get onboarding_mirror_snooze => 'Snooze. Snooze. Snooze.';

  @override
  String get onboarding_mirror_racing => 'My mind starts racing';

  @override
  String get onboarding_mirror_phone => 'I reach for my phone first';

  @override
  String get onboarding_mirror_drive => 'Fine, but I want more drive';

  @override
  String get onboarding_snooze_kicker => 'This is the alarm you already have.';

  @override
  String get onboarding_snooze_hint_1 => 'Tap Snooze. You know you want to.';

  @override
  String get onboarding_snooze_hint_2 => 'Again? Sure.';

  @override
  String get onboarding_snooze_hint_3 => 'One more. Classic.';

  @override
  String get onboarding_snooze_slide_hint => 'Okay, enough. Slide to stop.';

  @override
  String get onboarding_snooze_slide => 'slide to stop';

  @override
  String get onboarding_snooze_alarm => 'Alarm';

  @override
  String get onboarding_snooze_result_kicker => 'Three taps later';

  @override
  String get onboarding_snooze_result_title => 'Gone. Before *breakfast.*';

  @override
  String get onboarding_snooze_replay => 'Replay';

  @override
  String get onboarding_year_kicker => 'Now do that every day';

  @override
  String get onboarding_year_title => 'You lose *a week* a year.';

  @override
  String get onboarding_year_hours_label => 'in bed, not sleeping';

  @override
  String get onboarding_year_days_label => 'gone, every year';

  @override
  String get onboarding_year_dot => 'Each dot is one day';

  @override
  String get onboarding_year_lost => 'Snoozed away';

  @override
  String get onboarding_year_grid => '365 days, 7 lost to snoozing';

  @override
  String get onboarding_year_source =>
      '27 min × 365 days, at iPhone\'s 9-minute snooze.';

  @override
  String get onboarding_normal_kicker => 'If that stung a little';

  @override
  String get onboarding_normal_title => 'You\'re not lazy. You\'re *normal.*';

  @override
  String get onboarding_normal_label => 'of alarm mornings\nstart with snooze';

  @override
  String get onboarding_normal_grid => '56 of 100 mornings snoozed';

  @override
  String get onboarding_normal_source =>
      'Robbins et al., Scientific Reports. 21,222 people.';

  @override
  String get onboarding_normal_sub =>
      'It\'s not willpower. It\'s what wakes you.';

  @override
  String get onboarding_why_kicker => 'Same time. Different reason.';

  @override
  String get onboarding_why_title => 'Your alarm says when. Eala says *why.*';

  @override
  String get onboarding_why_your_alarm => 'Your alarm';

  @override
  String get onboarding_why_eala => 'Eala';

  @override
  String get onboarding_why_goals =>
      'Be the dad I never had.|Run my first marathon.|Launch before I’m 30.|Make my mom proud.|Pass the bar this time.|Get strong for my kids.|Write the book. Finally.';

  @override
  String get onboarding_why_source => 'Yours will say yours.';

  @override
  String get onboarding_why_build => 'Build mine';

  @override
  String get onboarding_kicker_building => 'Building your alarm';

  @override
  String get onboarding_name_title => 'What should Eala *call you?*';

  @override
  String get onboarding_name_hint => 'Your first name';

  @override
  String get onboarding_name_skip => 'Skip. I\'m a person of mystery';

  @override
  String get onboarding_soundtrack_title => 'What plays *behind it?*';

  @override
  String get onboarding_soundtrack_none => 'None';

  @override
  String get onboarding_soundtrack_none_note =>
      'Just the voice, nothing behind it';

  @override
  String get onboarding_when_kicker => 'Last question, promise';

  @override
  String get onboarding_when_title => 'When should Eala *wake you?*';

  @override
  String get onboarding_when_source =>
      'Scroll each wheel, just like your iPhone clock.';

  @override
  String get onboarding_when_button => 'Write my first message';

  @override
  String get onboarding_writing_title => 'Writing your *first message*';

  @override
  String get onboarding_writing_sub =>
      'Actually reading what you wrote. Unlike most group chats.';

  @override
  String onboarding_writing_noted(String topic) {
    return '$topic, noted';
  }

  @override
  String onboarding_writing_kept(String words) {
    return '\"$words\", kept';
  }

  @override
  String onboarding_writing_voice(String voice) {
    return 'Recording in $voice\'s voice';
  }

  @override
  String get onboarding_writing_promise_label =>
      'While you wait, one small promise';

  @override
  String get onboarding_writing_promise => '\"When Eala talks, I get up.\"';

  @override
  String get onboarding_writing_hold => 'Hold to promise';

  @override
  String get onboarding_writing_promised => 'Promised.';

  @override
  String get onboarding_writing_source =>
      'Hold for 2 seconds. Saying it makes it real.';

  @override
  String onboarding_hear_date(String day, String time) {
    return 'Your first message · $day, $time';
  }

  @override
  String get onboarding_hear_play => 'Play';

  @override
  String get onboarding_hear_pause => 'Pause';

  @override
  String get onboarding_hear_again => 'Play again';

  @override
  String get onboarding_hear_rest => 'The rest is waiting for your alarm.';

  @override
  String get onboarding_hear_button => 'Make it my alarm';

  @override
  String get onboarding_alarm_kicker => 'One quick yes';

  @override
  String get onboarding_alarm_title => 'Your iPhone has *trust issues.*';

  @override
  String get onboarding_alarm_sub =>
      'Allow alarms so Eala rings through Silent and Focus.';

  @override
  String get onboarding_alarm_silent => 'Silent mode';

  @override
  String onboarding_alarm_yours(String time) {
    return 'Your $time alarm';
  }

  @override
  String get onboarding_alarm_rings => 'Still rings';

  @override
  String get onboarding_alarm_cant => 'Can\'t ring';

  @override
  String get onboarding_alarm_denied =>
      'Eala can\'t ring without this. You can turn it on anytime in Settings.';

  @override
  String get onboarding_alarm_failed => 'We couldn\'t set your alarm.';

  @override
  String get onboarding_notify_kicker => 'No surprise charges';

  @override
  String get onboarding_notify_title =>
      'We\'ll warn you *before* we charge you.';

  @override
  String get onboarding_notify_sub =>
      'A radical idea for a subscription app, apparently.';

  @override
  String get onboarding_notify_day => 'Day 2';

  @override
  String get onboarding_notify_text =>
      'Trial ends tomorrow. Keep it, or cancel in two taps.';

  @override
  String get onboarding_notify_button => 'Turn on notifications';

  @override
  String onboarding_paywall_title(String time) {
    return 'Your $time alarm is *ready.* Keep it?';
  }

  @override
  String get onboarding_paywall_f1 => 'A new message every time';

  @override
  String get onboarding_paywall_f1_note =>
      'Written for your goal. Never repeated.';

  @override
  String onboarding_paywall_f2(int voices, int tones) {
    return '$voices voices, $tones tones';
  }

  @override
  String get onboarding_paywall_f2_note => 'Gentle friend or tough coach.';

  @override
  String get onboarding_paywall_f3 => 'Rings through Silent and Focus';

  @override
  String get onboarding_paywall_f3_note => 'Even with the app closed.';

  @override
  String get onboarding_paywall_f4 => 'Up to 3 alarms';

  @override
  String get onboarding_paywall_f4_note => 'Different times on different days.';

  @override
  String get onboarding_paywall_f5 => 'Missed it? It waits';

  @override
  String get onboarding_paywall_f5_note => 'Your message is kept for 24 hours.';

  @override
  String get onboarding_paywall_f6 => 'Your journey, kept';

  @override
  String get onboarding_paywall_f6_note =>
      'Every win and setback, in one place.';

  @override
  String get onboarding_paywall_monthly => 'Monthly';

  @override
  String get onboarding_paywall_monthly_price => '\$9.99/mo';

  @override
  String get onboarding_paywall_annual => 'Annual';

  @override
  String get onboarding_paywall_annual_price => '\$1.54/week';

  @override
  String get onboarding_paywall_free_days => '3 days free';

  @override
  String get onboarding_paywall_start_trial => 'Start my 3 free days';

  @override
  String get onboarding_paywall_subscribe_monthly =>
      'Subscribe for \$9.99/month';

  @override
  String get onboarding_paywall_note_annual =>
      '3 days free, then \$79.99 a year';

  @override
  String get onboarding_paywall_note_monthly =>
      'Billed monthly. Cancel anytime in Settings.';

  @override
  String get onboarding_offer_kicker => 'Before you go';

  @override
  String get onboarding_offer_title => 'Fine. Here\'s the *honest discount.*';

  @override
  String get onboarding_offer_was => '\$79.99/year';

  @override
  String get onboarding_offer_now => '\$47.99';

  @override
  String get onboarding_offer_per =>
      'per year · \$0.92 a week · price never goes up';

  @override
  String get onboarding_offer_button => 'Start 3 free days at \$47.99';

  @override
  String get onboarding_offer_no => 'No thanks';

  @override
  String get onboarding_offer_note => 'Then \$47.99/year. Cancel anytime.';

  @override
  String get onboarding_done_kicker => 'You\'re in';

  @override
  String onboarding_done_title(String time) {
    return 'See you at *$time*.';
  }

  @override
  String get onboarding_done_sub => 'Now go to sleep. Seriously.';

  @override
  String get onboarding_done_keep => 'Keep your alarm safe on every phone';

  @override
  String get onboarding_finish_failed =>
      'Something went wrong. Please try again.';

  @override
  String get onboarding_save_failed =>
      'Couldn\'t save your goal. Check your connection.';

  @override
  String get onboarding_sign_in_apple => 'Continue with Apple';

  @override
  String get onboarding_sign_in_google => 'Continue with Google';

  @override
  String get onboarding_sign_in_or => 'or';

  @override
  String get onboarding_sign_in_email => 'Email';

  @override
  String get onboarding_sign_in_email_hint => 'you@example.com';

  @override
  String get onboarding_sign_in_email_button => 'Email me a sign-in link';

  @override
  String get onboarding_snooze_button => 'Snooze';

  @override
  String onboarding_snooze_lost(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get onboarding_snooze_min_unit => ' min';

  @override
  String get onboarding_year_hours_unit => ' h';

  @override
  String get onboarding_year_days_unit => ' days';

  @override
  String get onboarding_why_beeps => 'just beeps';

  @override
  String get onboarding_why_speaks => 'speaks *your why*';

  @override
  String get onboarding_why_card =>
      'An Eala alarm at 6:30 AM, every day, for a goal';

  @override
  String get onboarding_why_am => 'AM';

  @override
  String get onboarding_goal_title => 'What\'s your goal *about?*';

  @override
  String get onboarding_goal_sub =>
      'Pick one. Overachievers can add more later.';

  @override
  String get onboarding_name_label => 'First name';

  @override
  String get onboarding_voice_title => 'Who\'s waking you *up?*';

  @override
  String get onboarding_words_title => 'What exactly do you *want?*';

  @override
  String get onboarding_words_sub => 'Say it in a sentence or two.';

  @override
  String get onboarding_words_label => 'Your goal';

  @override
  String get onboarding_reason_kicker => 'The important one';

  @override
  String get onboarding_reason_title => 'Why does it *matter* to you?';

  @override
  String get onboarding_reason_sub =>
      'Eala says this when you want five more minutes.';

  @override
  String get onboarding_reason_label => 'Your reason';

  @override
  String get onboarding_write_hint => 'Type it, or tap the mic';

  @override
  String get onboarding_write_starters => 'Or start from one of these';

  @override
  String get onboarding_alarm_card =>
      'Even with Silent mode on, your alarm still rings';

  @override
  String get onboarding_notify_app => 'Eala';

  @override
  String onboarding_done_title_named(String time, String name) {
    return 'See you at *$time*, $name.';
  }

  @override
  String get onboarding_writing_progress => 'Progress';

  @override
  String get onboarding_today => 'Today';

  @override
  String get onboarding_hear_tweak => 'Tweak it';

  @override
  String get onboarding_paywall_f7 => '100 messages a month';

  @override
  String get onboarding_paywall_f7_note => 'More than you\'ll need.';

  @override
  String get onboarding_paywall_restore => 'Restore';

  @override
  String onboarding_preview_stop(String name) {
    return 'Stop $name';
  }

  @override
  String onboarding_preview_hear(String name) {
    return 'Hear $name';
  }

  @override
  String get onboarding_write_mic => 'Say it out loud';

  @override
  String get onboarding_hear_position => 'Message position';

  @override
  String get onboarding_slide_to_stop => 'Slide to stop';

  @override
  String get journey_title => 'Your Journey';

  @override
  String get journey_view_history => 'View history';

  @override
  String get journey_first_update => 'Add your first update';

  @override
  String get journey_add_update => 'Add update';

  @override
  String journey_latest(String date) {
    return 'Latest update · $date';
  }

  @override
  String get journey_empty_question =>
      'What’s changed since you set this goal?';

  @override
  String journey_began(String date) {
    return 'Your journey began on $date.';
  }

  @override
  String get journey_today => 'Today';

  @override
  String get journey_yesterday => 'Yesterday';

  @override
  String journey_item_semantics(String day, String text) {
    return '$day: $text. Edit.';
  }

  @override
  String get update_sheet_new => 'What’s changed?';

  @override
  String get update_sheet_edit => 'Edit update';

  @override
  String get update_hint =>
      'Something you achieved, learned, or struggled with…';

  @override
  String get update_feel => 'How do you feel?';

  @override
  String get update_save => 'Save';

  @override
  String get update_delete => 'Delete update';

  @override
  String get update_delete_title => 'Delete this update?';

  @override
  String get update_delete_message => 'It will be removed from Your Journey.';

  @override
  String get journey_save_failed =>
      'Couldn’t save your update. Check your connection and try again.';

  @override
  String get journey_delete_failed =>
      'Couldn’t delete this update. Check your connection and try again.';

  @override
  String reason_delete_updates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count updates will be deleted too.',
      one: 'Its update will be deleted too.',
    );
    return '$_temp0';
  }
}
