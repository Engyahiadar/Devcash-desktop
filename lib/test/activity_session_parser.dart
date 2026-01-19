import 'dart:io';
import 'dart:math';

/// Represents different coding periods based on time of day
enum CodingPeriod {
  energetic, // 5AM - 9AM
  ordinary,  // 9AM - 5PM
  nightOwl,  // 5PM - 10PM
  vampire    // 10PM - 5AM
}

/// Represents a single action within a session
class SessionAction {
  final String type; // 'Switch to', 'Edit', 'Executed'
  final String filePath;
  final DateTime timestamp;
  final String? status; // only for 'Executed' actions

  SessionAction({
    required this.type,
    required this.filePath,
    required this.timestamp,
    this.status,
  });
}

/// Represents extracted information from a single session
class SessionInfo {
  final DateTime startTime;
  final DateTime endTime;
  final Duration sessionTime;
  final Duration activeTime;
  final int successfulRuns;
  final int errorRuns;
  final Duration? meanTimeToFixError;
  final CodingPeriod codingPeriod;
  final String projectName;
  final List<SessionAction> actions;

  SessionInfo({
    required this.startTime,
    required this.endTime,
    required this.sessionTime,
    required this.activeTime,
    required this.successfulRuns,
    required this.errorRuns,
    this.meanTimeToFixError,
    required this.codingPeriod,
    required this.projectName,
    required this.actions,
  });

  @override
  String toString() {
    return '''
SessionInfo:
  Start Time: $startTime
  End Time: $endTime
  Session Time: ${sessionTime.inMinutes}m ${sessionTime.inSeconds % 60}s
  Active Time: ${activeTime.inMinutes}m ${activeTime.inSeconds % 60}s
  Successful Runs: $successfulRuns
  Error Runs: $errorRuns
  Mean Time to Fix Error: ${meanTimeToFixError?.inSeconds}s
  Coding Period: ${codingPeriod.name}
  Project Name: $projectName
  Total Actions: ${actions.length}
''';
  }
}

/// Main parser class for extracting session information
class ActivitySessionParser {
  static const int _activeTimeThresholdMinutes = 5; // 5 minutes threshold for active time

  /// Parse the activity log file and return list of session information
  Future<List<SessionInfo>> parseLogFile(String filePath) async {
    try {
      final file = File(filePath);
      final content = await file.readAsString();
      return _parseLogContent(content);
    } catch (e) {
      throw Exception('Failed to read log file: $e');
    }
  }

  /// Parse log content and extract sessions
  List<SessionInfo> _parseLogContent(String content) {
    final lines = content.split('\n').where((line) => line.trim().isNotEmpty).toList();
    final sessions = <SessionInfo>[];

    List<String> currentSessionLines = [];

    for (final line in lines) {
      if (line.startsWith('Session started at:')) {
        // If we have a previous session without proper end, process it
        if (currentSessionLines.isNotEmpty) {
          final sessionInfo = _parseSession(currentSessionLines);
          if (sessionInfo != null) sessions.add(sessionInfo);
        }
        // Start new session
        currentSessionLines = [line];
      } else if (line.startsWith('Session ended at:')) {
        currentSessionLines.add(line);
        final sessionInfo = _parseSession(currentSessionLines);
        if (sessionInfo != null) sessions.add(sessionInfo);
        currentSessionLines = [];
      } else if (currentSessionLines.isNotEmpty) {
        currentSessionLines.add(line);
      }
    }

    // Handle last session if it doesn't have proper ending
    if (currentSessionLines.isNotEmpty) {
      final sessionInfo = _parseSession(currentSessionLines);
      if (sessionInfo != null) sessions.add(sessionInfo);
    }

    return sessions;
  }

  /// Parse individual session from lines
  SessionInfo? _parseSession(List<String> sessionLines) {
    if (sessionLines.isEmpty) return null;

    try {
      final startTime = _extractStartTime(sessionLines.first);
      if (startTime == null) return null;

      final actions = _extractActions(sessionLines);
      if (actions.isEmpty) {
        // Empty session - return minimal info
        return SessionInfo(
          startTime: startTime,
          endTime: startTime,
          sessionTime: Duration.zero,
          activeTime: Duration.zero,
          successfulRuns: 0,
          errorRuns: 0,
          codingPeriod: _determineCodingPeriod(startTime, startTime),
          projectName: 'Unknown',
          actions: [],
        );
      }

      final endTime = _determineEndTime(sessionLines, actions);
      final sessionTime = endTime.difference(startTime);
      final activeTime = _calculateActiveTime(actions);
      final executionStats = _calculateExecutionStats(actions);
      final meanTimeToFix = _calculateMeanTimeToFixError(actions);
      final codingPeriod = _determineCodingPeriod(startTime, endTime);
      final projectName = _extractProjectName(actions);

      return SessionInfo(
        startTime: startTime,
        endTime: endTime,
        sessionTime: sessionTime,
        activeTime: activeTime,
        successfulRuns: executionStats['success'] ?? 0,
        errorRuns: executionStats['error'] ?? 0,
        meanTimeToFixError: meanTimeToFix,
        codingPeriod: codingPeriod,
        projectName: projectName,
        actions: actions,
      );
    } catch (e) {
      print('Error parsing session: $e');
      return null;
    }
  }

  /// Extract start time from session start line
  DateTime? _extractStartTime(String startLine) {
    final regex = RegExp(r'Session started at: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
    final match = regex.firstMatch(startLine);
    if (match != null) {
      return _parseDateTime(match.group(1)!);
    }
    return null;
  }

  /// Extract all actions from session lines
  List<SessionAction> _extractActions(List<String> sessionLines) {
    final actions = <SessionAction>[];

    for (final line in sessionLines.skip(1)) {
      if (line.startsWith('Session ended at:')) continue;

      final action = _parseActionLine(line);
      if (action != null) {
        actions.add(action);
      }
    }

    return actions;
  }

  /// Parse individual action line
  SessionAction? _parseActionLine(String line) {
    // Switch to: path, Time: timestamp
    if (line.startsWith('Switch to:')) {
      final regex = RegExp(r'Switch to: (.+), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
      final match = regex.firstMatch(line);
      if (match != null) {
        return SessionAction(
          type: 'Switch to',
          filePath: match.group(1)!,
          timestamp: _parseDateTime(match.group(2)!),
        );
      }
    }
    // Edit: path, Time: timestamp
    else if (line.startsWith('Edit:')) {
      final regex = RegExp(r'Edit: (.+), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
      final match = regex.firstMatch(line);
      if (match != null) {
        return SessionAction(
          type: 'Edit',
          filePath: match.group(1)!,
          timestamp: _parseDateTime(match.group(2)!),
        );
      }
    }
    // Executed: path, Status: status, Time: timestamp
    else if (line.startsWith('Executed:')) {
      final regex = RegExp(r'Executed: (.+), Status: (\w+), Time: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
      final match = regex.firstMatch(line);
      if (match != null) {
        return SessionAction(
          type: 'Executed',
          filePath: match.group(1)!,
          timestamp: _parseDateTime(match.group(3)!),
          status: match.group(2)!,
        );
      }
    }

    return null;
  }

  /// Parse datetime string in format: 2025/06/30 12:54:45
  DateTime _parseDateTime(String dateTimeStr) {
    final parts = dateTimeStr.split(' ');
    final dateParts = parts[0].split('/');
    final timeParts = parts[1].split(':');

    return DateTime(
      int.parse(dateParts[0]), // year
      int.parse(dateParts[1]), // month
      int.parse(dateParts[2]), // day
      int.parse(timeParts[0]), // hour
      int.parse(timeParts[1]), // minute
      int.parse(timeParts[2]), // second
    );
  }

  /// Determine session end time
  DateTime _determineEndTime(List<String> sessionLines, List<SessionAction> actions) {
    // Check for explicit end time
    final endLine = sessionLines.lastWhere(
          (line) => line.startsWith('Session ended at:'),
      orElse: () => '',
    );

    if (endLine.isNotEmpty) {
      final regex = RegExp(r'Session ended at: (\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})');
      final match = regex.firstMatch(endLine);
      if (match != null) {
        return _parseDateTime(match.group(1)!);
      }
    }

    // If no explicit end time, use last action timestamp
    if (actions.isNotEmpty) {
      return actions.last.timestamp;
    }

    // Fallback to start time if no actions
    return _extractStartTime(sessionLines.first) ?? DateTime.now();
  }

  /// Calculate active time based on action intervals
  Duration _calculateActiveTime(List<SessionAction> actions) {
    if (actions.length < 2) return Duration.zero;

    Duration totalActiveTime = Duration.zero;

    for (int i = 1; i < actions.length; i++) {
      final timeDiff = actions[i].timestamp.difference(actions[i - 1].timestamp);

      // If time difference is under threshold, consider it active time
      if (timeDiff.inMinutes <= _activeTimeThresholdMinutes) {
        totalActiveTime += timeDiff;
      }
    }

    return totalActiveTime;
  }

  /// Calculate execution statistics (success/error counts)
  Map<String, int> _calculateExecutionStats(List<SessionAction> actions) {
    final stats = {'success': 0, 'error': 0};

    for (final action in actions) {
      if (action.type == 'Executed') {
        if (action.status == 'success') {
          stats['success'] = stats['success']! + 1;
        } else if (action.status == 'error') {
          stats['error'] = stats['error']! + 1;
        }
      }
    }

    return stats;
  }

  /// Calculate mean time to fix errors
  Duration? _calculateMeanTimeToFixError(List<SessionAction> actions) {
    final fixTimes = <Duration>[];

    for (int i = 0; i < actions.length; i++) {
      final action = actions[i];

      if (action.type == 'Executed' && action.status == 'error') {
        // Look for next successful execution on same file
        for (int j = i + 1; j < actions.length; j++) {
          final nextAction = actions[j];

          if (nextAction.type == 'Executed' &&
              nextAction.status == 'success' &&
              nextAction.filePath == action.filePath) {

            final fixTime = nextAction.timestamp.difference(action.timestamp);
            fixTimes.add(fixTime);
            break;
          }
        }
      }
    }

    if (fixTimes.isEmpty) return null;

    final totalMs = fixTimes.fold<int>(0, (sum, duration) => sum + duration.inMilliseconds);
    return Duration(milliseconds: (totalMs / fixTimes.length).round());
  }

  /// Determine coding period based on session time
  CodingPeriod _determineCodingPeriod(DateTime startTime, DateTime endTime) {
    final periodDurations = <CodingPeriod, Duration>{
      CodingPeriod.energetic: Duration.zero,
      CodingPeriod.ordinary: Duration.zero,
      CodingPeriod.nightOwl: Duration.zero,
      CodingPeriod.vampire: Duration.zero,
    };

    DateTime current = startTime;

    while (current.isBefore(endTime)) {
      final nextHour = DateTime(current.year, current.month, current.day, current.hour + 1);
      final segmentEnd = nextHour.isAfter(endTime) ? endTime : nextHour;
      final segmentDuration = segmentEnd.difference(current);

      final period = _getHourPeriod(current.hour);
      periodDurations[period] = periodDurations[period]! + segmentDuration;

      current = nextHour;
    }

    // Return period with longest duration
    return periodDurations.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  /// Get coding period for specific hour
  CodingPeriod _getHourPeriod(int hour) {
    if (hour >= 5 && hour < 9) return CodingPeriod.energetic;
    if (hour >= 9 && hour < 17) return CodingPeriod.ordinary;
    if (hour >= 17 && hour < 22) return CodingPeriod.nightOwl;
    return CodingPeriod.vampire;
  }

  /// Extract project name from file paths
  String _extractProjectName(List<SessionAction> actions) {
    if (actions.isEmpty) return 'Unknown';

    final paths = actions.map((action) => action.filePath).toSet().toList();
    if (paths.length == 1) {
      return _extractProjectFromPath(paths.first);
    }

    // Find common path prefix (excluding drive letter)
    final commonPath = _findLongestCommonPath(paths);
    return commonPath.isNotEmpty ? commonPath : 'Unknown';
  }

  /// Extract project name from single path
  String _extractProjectFromPath(String path) {
    final parts = path.split(RegExp(r'[/\\]'));
    if (parts.length <= 2) return 'Unknown'; // Just drive and file

    // Remove drive letter and return parent directory
    return parts.skip(1).take(parts.length - 2).join('/');
  }

  /// Find longest common path among multiple paths
  String _findLongestCommonPath(List<String> paths) {
    if (paths.isEmpty) return 'Unknown';
    if (paths.length == 1) return _extractProjectFromPath(paths.first);

    // Normalize paths and split
    final normalizedPaths = paths.map((p) => p.split(RegExp(r'[/\\]'))).toList();

    // Skip drive letter (first part)
    final pathParts = normalizedPaths.map((parts) => parts.skip(1).toList()).toList();

    final commonParts = <String>[];
    final minLength = pathParts.map((parts) => parts.length).reduce(min);

    for (int i = 0; i < minLength - 1; i++) { // -1 to exclude filename
      final part = pathParts.first[i];
      if (pathParts.every((parts) => parts[i] == part)) {
        commonParts.add(part);
      } else {
        break;
      }
    }

    return commonParts.isNotEmpty ? commonParts.join('/') : 'Unknown';
  }
}