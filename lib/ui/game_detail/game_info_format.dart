import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:kirokuvn/core/models/vn_metadata.dart';

/// `1800` -> "30 hours", `90` -> "1.5 hours", `45` -> "45 min".
String formatMinutes(int minutes) {
  if (minutes < 60) return '$minutes min';
  final hours = minutes / 60;
  final text = hours == hours.roundToDouble()
      ? hours.toInt().toString()
      : hours.toStringAsFixed(1);
  return '$text ${text == '1' ? 'hour' : 'hours'}';
}

const _lengthLabels = [
  'Very short (under 2 hours)',
  'Short (2-10 hours)',
  'Medium (10-30 hours)',
  'Long (30-50 hours)',
  'Very long (over 50 hours)',
];

/// Estimated play time: the average of user votes when available, otherwise
/// VNDB's rough 1-5 estimate. Null if VNDB has neither.
String? lengthText(VnMetadata meta) {
  final minutes = meta.lengthMinutes;
  if (minutes != null) {
    final votes = meta.lengthVotes;
    final suffix = votes == null || votes <= 0
        ? ''
        : ' ($votes ${votes == 1 ? 'vote' : 'votes'})';
    return '${formatMinutes(minutes)}$suffix';
  }
  final rating = meta.lengthRating;
  if (rating != null && rating >= 1 && rating <= _lengthLabels.length) {
    return '${_lengthLabels[rating - 1]}, rough estimate';
  }
  return null;
}

/// User-facing message for a failed launch.
String launchFailureMessage(LaunchFailure failure) {
  return switch (failure) {
    LaunchFailure.exeNotFound =>
      'The game file could not be found. It may have been moved or deleted.',
    LaunchFailure.folderNotFound =>
      'The game folder could not be found. It may have been moved or deleted.',
    LaunchFailure.startFailed => 'The game could not be started.',
  };
}

String playStatusLabel(PlayStatus status) {
  return switch (status) {
    PlayStatus.notStarted => 'Not started',
    PlayStatus.playing => 'Playing',
    PlayStatus.completed => 'Completed',
    PlayStatus.onHold => 'On hold',
    PlayStatus.dropped => 'Dropped',
  };
}

/// `45000` -> "12 h 30 min".
String playTimeText(int seconds) {
  final minutes = seconds ~/ 60;
  if (minutes < 1) {
    return seconds == 0 ? 'Not played yet' : 'Less than a minute';
  }
  if (minutes < 60) return '$minutes min';
  final rest = minutes % 60;
  return rest == 0 ? '${minutes ~/ 60} h' : '${minutes ~/ 60} h $rest min';
}

/// `2026-03-07`
String dateText(DateTime d) {
  final month = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$month-$day';
}
