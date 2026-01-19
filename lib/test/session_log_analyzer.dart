import 'dart:io';

/// A class to parse and analyze VS Code activity session logs.
class SessionLogAnalyzer {
  /// The maximum time allowed between two consecutive actions to be considered
  /// part of a continuous "active" coding period.
  final Duration activeTimeThreshold;

  SessionLogAnalyzer({this.activeTimeThreshold = const Duration(minutes: 5)});

  /// Reads and analyzes a log file from the given path.
  ///
  /// Returns a list of [AnalyzedSession] objects, each representing one
  /// session from the log file. It gracefully handles file I/O errors and
  /// malformed session data.
  Future<List<AnalyzedSession>> analyzeLogFile(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        print('Error: Log file not found at $filePath');
        return [];
      }
      final content = await file.readAsString();
      if (content.trim().isEmpty) {
        return [];
      }
      return _parseSessionsFromContent(content);
    } catch (e) {
      print('An error occurred while reading or parsing the file: $e');
      return [];
    }
  }

  /// Parses the raw string content of the log file into sessions.
  List<AnalyzedSession> _parseSessionsFromContent(String content) {
    final analyzedSessions = <AnalyzedSession>[];
    final sessionBlocks = content.split('Session started at:');

    for (final block in sessionBlocks) {
      if (block.trim().isEmpty) continue;
      // Re-add the delimiter that was removed by split()
      final fullBlock = 'Session started at:$block';
      final session = _analyzeSingleSessionBlock(fullBlock);
      if (session != null) {
        analyzedSessions.add(session);
      }
    }
    return analyzedSessions;
  }

  /// Analyzes a single raw string block representing one session.
  AnalyzedSession? _analyzeSingleSessionBlock(String block) {
    final lines =
    block.trim().split('\n').where((l) => l.trim().isNotEmpty).toList();
    if (lines.length < 2) {
      // A session needs at least a start and one other action.
      return null;
    }

    final actions = _parseActions(lines);
    if (actions.isEmpty) return null;

    final startTime = actions.first.timestamp;
    final endTime = actions.last.timestamp;
    final sessionTime = endTime.difference(startTime);

    final successfulRuns =
    _countExecutions(actions, status: 'success');
    final errorRuns = _countExecutions(actions, status: 'error');

    return AnalyzedSession(
      startTime: startTime,
      endTime: endTime,
      sessionTime: sessionTime,
      activeTime: _calculateActiveTime(actions, activeTimeThreshold),
      successfulRuns: successfulRuns,
      errorRuns: errorRuns,
      meanTimeToFixError: _calculateMeanTimeToFix(actions),
      codingPeriod: _determineCodingPeriod(actions),
      projectName: _extractProjectName(actions),
    );
  }

  // ---------------------------------------------------------------------------
  // Sub-Functions for Analysis
  // ---------------------------------------------------------------------------

  /// Parses raw log lines into a structured list of [_LogAction] objects.
  List<_LogAction> _parseActions(List<String> lines) {
    final actions = <_LogAction>[];
    for (final line in lines) {
      try {
        final action = _LogAction.fromString(line);
        if (action != null) {
          actions.add(action);
        }
      } catch (e) {
        // Ignore malformed lines
        // print('Skipping malformed line: $line');
      }
    }
    // Ensure actions are sorted by time, as logs should be sequential.
    actions.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return actions;
  }

  /// Calculates total active time based on a threshold between actions.
  Duration _calculateActiveTime(
      List<_LogAction> actions, Duration threshold) {
    var activeDuration = Duration.zero;
    for (int i = 0; i < actions.length - 1; i++) {
      final timeDiff =
      actions[i + 1].timestamp.difference(actions[i].timestamp);
      if (timeDiff <= threshold) {
        activeDuration += timeDiff;
      }
    }
    return activeDuration;
  }

  /// Counts execution events with a specific status ('success' or 'error').
  int _countExecutions(List<_LogAction> actions, {required String status}) {
    return actions
        .where((a) => a.type == _ActionType.executed && a.status == status)
        .length;
  }

  /// Calculates the average time between an error and its subsequent success for the same file.
  Duration? _calculateMeanTimeToFix(List<_LogAction> actions) {
    final openErrors = <String, DateTime>{}; // File path -> Error timestamp
    final fixDurations = <Duration>[];

    for (final action in actions) {
      if (action.type == _ActionType.executed && action.path != null) {
        if (action.status == 'error') {
          // Log the time of the latest error for this file.
          openErrors[action.path!] = action.timestamp;
        } else if (action.status == 'success' &&
            openErrors.containsKey(action.path)) {
          // If a success occurs for a file with a logged error, it's a fix.
          final errorTime = openErrors[action.path!]!;
          fixDurations.add(action.timestamp.difference(errorTime));
          // Remove the error so it can't be "fixed" again.
          openErrors.remove(action.path);
        }
      }
    }

    if (fixDurations.isEmpty) return null;

    final totalFixTime =
    fixDurations.reduce((value, element) => value + element);
    return totalFixTime ~/ fixDurations.length;
  }

  /// Determines the dominant coding period for the session.
  String _determineCodingPeriod(List<_LogAction> actions) {
    final periodDurations = <_CodingPeriod, Duration>{
      _CodingPeriod.energetic: Duration.zero,
      _CodingPeriod.ordinary: Duration.zero,
      _CodingPeriod.nightOwl: Duration.zero,
      _CodingPeriod.vampire: Duration.zero,
    };

    for (int i = 0; i < actions.length - 1; i++) {
      final start = actions[i].timestamp;
      final end = actions[i + 1].timestamp;
      _distributeDuration(start, end, periodDurations);
    }

    if (periodDurations.values.every((d) => d.inSeconds == 0)) {
      return "Unknown";
    }

    // Find the period with the longest duration.
    final dominantPeriod = periodDurations.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    return dominantPeriod.name;
  }

  /// A helper to split a time interval across different coding periods.
  void _distributeDuration(DateTime start, DateTime end,
      Map<_CodingPeriod, Duration> periodDurations) {
    var current = start;
    while (current.isBefore(end)) {
      final period = _CodingPeriod.fromTime(current);
      final nextBoundary = period.nextBoundary(current);
      final chunkEnd = end.isBefore(nextBoundary) ? end : nextBoundary;
      final chunkDuration = chunkEnd.difference(current);
      periodDurations[period] = (periodDurations[period] ?? Duration.zero) + chunkDuration;
      current = chunkEnd;
    }
  }

  /// Extracts the project name by finding the longest common directory path.
  String _extractProjectName(List<_LogAction> actions) {
    final paths = actions
        .where((a) => a.path != null)
        .map((a) => a.path!)
        .toSet()
        .toList();

    if (paths.isEmpty) return 'Unknown';

    // Get directory paths
    final directories = paths.map((p) => p.substring(0, p.lastIndexOf(Platform.pathSeparator))).toList();

    if (directories.isEmpty) return 'Unknown';

    String commonPrefix = directories[0];
    for (int i = 1; i < directories.length; i++) {
      while (!directories[i].startsWith(commonPrefix)) {
        commonPrefix = commonPrefix.substring(0, commonPrefix.lastIndexOf(Platform.pathSeparator));
        if (commonPrefix.length <= 3) break; // Reached drive root
      }
    }

    // Remove drive letter (e.g., "C:") and leading separator
    if (commonPrefix.contains(':')) {
      commonPrefix = commonPrefix.substring(commonPrefix.indexOf(':') + 1);
    }
    if (commonPrefix.startsWith(Platform.pathSeparator)) {
      commonPrefix = commonPrefix.substring(1);
    }

    return commonPrefix.isEmpty ? 'Unknown' : commonPrefix;
  }
}

/// A data class holding the results of a single analyzed session.
class AnalyzedSession {
  final DateTime startTime;
  final DateTime endTime;
  final Duration sessionTime;
  final Duration activeTime;
  final int successfulRuns;
  final int errorRuns;
  final Duration? meanTimeToFixError;
  final String codingPeriod;
  final String projectName;

  AnalyzedSession({
    required this.startTime,
    required this.endTime,
    required this.sessionTime,
    required this.activeTime,
    required this.successfulRuns,
    required this.errorRuns,
    this.meanTimeToFixError,
    required this.codingPeriod,
    required this.projectName,
  });

  @override
  String toString() {
    return '''
    -------------------------------------------
    Project: $projectName
    Period: $codingPeriod
    -------------------------------------------
    - Session Start: $startTime
    - Session End:   $endTime
    - Total Duration: ${sessionTime.inMinutes} minutes
    - Active Time:    ${activeTime.inMinutes} minutes
    - Executions:     $successfulRuns success, $errorRuns error(s)
    - Avg. Fix Time:  ${meanTimeToFixError?.inSeconds ?? 'N/A'} seconds
    ''';
  }
}

// -----------------------------------------------------------------------------
// Internal Helper Enums and Classes
// -----------------------------------------------------------------------------

enum _ActionType { sessionStart, sessionEnd, switched, edit, executed }

/// Represents a single parsed line from the log file.
class _LogAction {
  final _ActionType type;
  final DateTime timestamp;
  final String? path;
  final String? status;

  _LogAction(
      {required this.type, required this.timestamp, this.path, this.status});

  /// Factory constructor to parse a raw log line.
  static _LogAction? fromString(String line) {
    // Regex patterns for different line types.
    final startRegex =
    RegExp(r'^Session started at: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
    final endRegex =
    RegExp(r'^Session ended at: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
    final switchRegex =
    RegExp(r'^Switch to: (.*), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
    final editRegex =
    RegExp(r'^Edit: (.*), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
    final execRegex = RegExp(
        r'^Executed: (.*), Status: (success|error), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');

    Match? match;

    DateTime parseTime(String t) =>
        DateTime.parse(t.replaceFirst(' ', 'T').replaceAll('/', '-'));

    if ((match = startRegex.firstMatch(line)) != null) {
      return _LogAction(type: _ActionType.sessionStart, timestamp: parseTime(match!.group(1)!));
    }
    if ((match = endRegex.firstMatch(line)) != null) {
      return _LogAction(type: _ActionType.sessionEnd, timestamp: parseTime(match!.group(1)!));
    }
    if ((match = switchRegex.firstMatch(line)) != null) {
      return _LogAction(type: _ActionType.switched, path: match!.group(1)!, timestamp: parseTime(match.group(2)!));
    }
    if ((match = editRegex.firstMatch(line)) != null) {
      return _LogAction(type: _ActionType.edit, path: match!.group(1)!, timestamp: parseTime(match.group(2)!));
    }
    if ((match = execRegex.firstMatch(line)) != null) {
      return _LogAction(type: _ActionType.executed, path: match!.group(1)!, status: match.group(2)!, timestamp: parseTime(match.group(3)!));
    }
    return null;
  }
}

/// Enum representing the defined coding periods.
enum _CodingPeriod {
  energetic, // 5AM - 9AM
  ordinary, // 9AM - 5PM
  nightOwl, // 5PM - 10PM
  vampire; // 10PM - 5AM

  static _CodingPeriod fromTime(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 9) return energetic;
    if (hour >= 9 && hour < 17) return ordinary;
    if (hour >= 17 && hour < 22) return nightOwl;
    return vampire;
  }

  /// Calculates the next time boundary from a given time.
  DateTime nextBoundary(DateTime from) {
    switch (this) {
      case _CodingPeriod.energetic: // Ends at 9:00
        return DateTime(from.year, from.month, from.day, 9);
      case _CodingPeriod.ordinary: // Ends at 17:00 (5 PM)
        return DateTime(from.year, from.month, from.day, 17);
      case _CodingPeriod.nightOwl: // Ends at 22:00 (10 PM)
        return DateTime(from.year, from.month, from.day, 22);
      case _CodingPeriod.vampire: // Ends at 5:00 next day
        final boundary = DateTime(from.year, from.month, from.day, 5);
        // If we are in the early morning part (00:00-04:59), the boundary is today.
        // If we are in the late night part (22:00-23:59), boundary is next day.
        return from.hour >= 22 ? boundary.add(const Duration(days: 1)) : boundary;
    }
  }
}