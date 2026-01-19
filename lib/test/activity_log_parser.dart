import 'dart:io';
import 'dart:math';

/// Types of actionable log lines.
enum ActionType { switchTo, edit, executed }

/// Status for executed lines.
enum ExecStatus { success, error }

/// Coding periods.
enum CodingPeriod { energetic, ordinary, nightOwl, vampire }

extension CodingPeriodLabel on CodingPeriod {
  String get label {
    switch (this) {
      case CodingPeriod.energetic:
        return 'Energetic';
      case CodingPeriod.ordinary:
        return 'Ordinary';
      case CodingPeriod.nightOwl:
        return 'Night Owl';
      case CodingPeriod.vampire:
        return 'Vampire';
    }
  }
}

/// Represents a single actionable event (Switch/Edit/Executed).
class LogAction {
  final ActionType type;
  final DateTime time;
  final String? filePath; // May be null for malformed lines
  final ExecStatus? status; // Only for executed

  const LogAction({
    required this.type,
    required this.time,
    this.filePath,
    this.status,
  });

  bool get isExecuted => type == ActionType.executed;
}

/// Holds all raw data for a session (timestamps + actions).
class ActivitySession {
  final DateTime startTime;
  final List<LogAction> actions;
  /// The timestamp of the last line encountered in the session (could be
  /// a "Session ended at" line or simply last action).
  final DateTime endTime;

  ActivitySession({
    required this.startTime,
    required this.actions,
    required this.endTime,
  });

  /// Defensive clone with sorted actions.
  ActivitySession sorted() {
    final sorted = [...actions]..sort((a, b) => a.time.compareTo(b.time));
    final end = endTime.isBefore(sorted.isNotEmpty ? sorted.last.time : startTime)
        ? (sorted.isNotEmpty ? sorted.last.time : startTime)
        : endTime;
    return ActivitySession(startTime: startTime, actions: sorted, endTime: end);
  }
}

/// Final computed summary for a session.
class SessionSummary {
  final DateTime startTime;
  final DateTime endTime;
  final Duration sessionTime;
  final Duration activeTime;
  final int successfulRuns;
  final int errorRuns;
  /// Null if no measurable pairs.
  final Duration? meanTimeToFixError;
  final CodingPeriod codingPeriod;
  /// May be null if no stable common path.
  final String? projectName;

  SessionSummary({
    required this.startTime,
    required this.endTime,
    required this.sessionTime,
    required this.activeTime,
    required this.successfulRuns,
    required this.errorRuns,
    required this.meanTimeToFixError,
    required this.codingPeriod,
    required this.projectName,
  });

  Map<String, dynamic> toMap() => {
    'StartTime': startTime.toIso8601String(),
    'EndTime': endTime.toIso8601String(),
    'SessionTimeSeconds': sessionTime.inSeconds,
    'ActiveTimeSeconds': activeTime.inSeconds,
    'SuccessfulRuns': successfulRuns,
    'ErrorRuns': errorRuns,
    'MeanTimeToFixErrorSeconds': meanTimeToFixError?.inSeconds,
    'CodingPeriod': codingPeriod.label,
    'ProjectName': projectName,
  };

  String toPrettyString() {
    String fmt(Duration d) => _formatHms(d);
    return '''
StartTime: $startTime
EndTime:   $endTime
SessionTime: ${fmt(sessionTime)}
ActiveTime:  ${fmt(activeTime)}
SuccessfulRuns: $successfulRuns
ErrorRuns:      $errorRuns
MeanTimeToFixError: ${meanTimeToFixError == null ? '—' : fmt(meanTimeToFixError!)}
CodingPeriod: ${codingPeriod.label}
ProjectName: ${projectName ?? '—'}
''';
  }
}

/// Parser + Analyzer façade.
class ActivityLogParser {
  /// Primary entry: parse a whole file into session summaries.
  static Future<List<SessionSummary>> parseSummariesFromFile(
      String filePath, {
        Duration activeGap = const Duration(minutes: 5),
      }) async {
    final raw = await File(filePath).readAsString();
    final sessions = parseSessions(raw);
    return sessions
        .map((s) => _Analyzer.computeSummary(s, activeGap: activeGap))
        .toList();
  }

  /// Parses raw log text into sessions.
  ///
  /// Robust to:
  ///  - Missing "Session ended at"
  ///  - Empty sessions
  ///  - Interleaved or malformed lines (ignored)
  static List<ActivitySession> parseSessions(String raw) {
    final lines = raw.split(RegExp(r'\r?\n')).map((l) => l.trim()).toList();

    final sessionStartRe = RegExp(
      r'^Session started at:\s*(\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})$',
      caseSensitive: false,
    );
    final sessionEndRe = RegExp(
      r'^Session ended at:\s*(\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})$',
      caseSensitive: false,
    );
    final switchRe = RegExp(
      r'^Switch to:\s*(.*?),\s*Time:\s*(\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})$',
      caseSensitive: false,
    );
    final editRe = RegExp(
      r'^Edit:\s*(.*?),\s*Time:\s*(\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})$',
      caseSensitive: false,
    );
    final execRe = RegExp(
      r'^Executed:\s*(.*?),\s*Status:\s*(success|error),\s*Time:\s*(\d{4}/\d{2}/\d{2} \d{2}:\d{2}:\d{2})$',
      caseSensitive: false,
    );

    DateTime? curStart;
    final List<LogAction> curActions = [];
    DateTime? lastTimestampInSession;
    final List<ActivitySession> sessions = [];

    void closeSessionIfAny() {
      if (curStart == null) return;
      final start = curStart!;
      final end = lastTimestampInSession ?? start; // If empty, session is zero-length
      final sess = ActivitySession(startTime: start, actions: List.of(curActions), endTime: end);
      sessions.add(sess.sorted());
      curStart = null;
      curActions.clear();
      lastTimestampInSession = null;
    }

    for (final line in lines) {
      if (line.isEmpty) continue;

      final mStart = sessionStartRe.firstMatch(line);
      if (mStart != null) {
        // Starting a new session — close previous if open.
        closeSessionIfAny();
        final dt = _parseFixedDateTime(mStart.group(1)!);
        curStart = dt;
        lastTimestampInSession = dt;
        continue;
      }

      // If no session is open yet, ignore lines until a start appears.
      if (curStart == null) {
        continue;
      }

      final mEnd = sessionEndRe.firstMatch(line);
      if (mEnd != null) {
        final dt = _parseFixedDateTime(mEnd.group(1)!);
        lastTimestampInSession = dt;
        // Do NOT close immediately; allow further malformed lines but typically this is the last one.
        continue;
      }

      final mSwitch = switchRe.firstMatch(line);
      if (mSwitch != null) {
        final path = mSwitch.group(1)!.trim();
        final dt = _parseFixedDateTime(mSwitch.group(2)!);
        curActions.add(LogAction(type: ActionType.switchTo, time: dt, filePath: path));
        lastTimestampInSession = dt;
        continue;
      }

      final mEdit = editRe.firstMatch(line);
      if (mEdit != null) {
        final path = mEdit.group(1)!.trim();
        final dt = _parseFixedDateTime(mEdit.group(2)!);
        curActions.add(LogAction(type: ActionType.edit, time: dt, filePath: path));
        lastTimestampInSession = dt;
        continue;
      }

      final mExec = execRe.firstMatch(line);
      if (mExec != null) {
        final path = mExec.group(1)!.trim();
        final statusStr = mExec.group(2)!.toLowerCase();
        final dt = _parseFixedDateTime(mExec.group(3)!);
        final status = statusStr == 'success' ? ExecStatus.success : ExecStatus.error;
        curActions.add(LogAction(
          type: ActionType.executed,
          time: dt,
          filePath: path,
          status: status,
        ));
        lastTimestampInSession = dt;
        continue;
      }

      // Unknown / malformed line inside a session: ignore safely.
    }

    // Close trailing session if file ends without another session start.
    closeSessionIfAny();
    return sessions;
  }
}

/// Internal analyzer helpers.
class _Analyzer {
  static SessionSummary computeSummary(
      ActivitySession rawSession, {
        required Duration activeGap,
      }) {
    final session = rawSession.sorted();

    final start = session.startTime;
    final end = session.endTime.isBefore(start) ? start : session.endTime;
    final sessionTime = end.difference(start);

    final activeTime = _computeActiveTime(session.actions, activeGap);
    final successCount = session.actions.where((a) => a.isExecuted && a.status == ExecStatus.success).length;
    final errorCount = session.actions.where((a) => a.isExecuted && a.status == ExecStatus.error).length;
    final meanFix = _computeMeanTimeToFixError(session.actions);

    final period = _computeDominantCodingPeriod(start, end);
    final project = _computeProjectName(session.actions);

    return SessionSummary(
      startTime: start,
      endTime: end,
      sessionTime: sessionTime,
      activeTime: activeTime,
      successfulRuns: successCount,
      errorRuns: errorCount,
      meanTimeToFixError: meanFix,
      codingPeriod: period,
      projectName: project,
    );
  }

  /// Active time: sum of deltas between consecutive ACTIONS (Switch/Edit/Executed)
  /// where delta <= activeGap (inclusive).
  static Duration _computeActiveTime(List<LogAction> actions, Duration activeGap) {
    if (actions.length < 2) return Duration.zero;
    Duration sum = Duration.zero;
    for (int i = 0; i < actions.length - 1; i++) {
      final dt = actions[i + 1].time.difference(actions[i].time);
      if (!dt.isNegative && dt <= activeGap) {
        sum += dt;
      }
    }
    return sum;
  }

  /// Mean Time To Fix Error: per file, pair each ERROR with the next SUCCESS (FIFO).
  /// If no pairs, returns null.
  static Duration? _computeMeanTimeToFixError(List<LogAction> actions) {
    // Group sequentially per file with FIFO pairing.
    // Normalize file key as lowercase + normalized slashes for Windows.
    String? keyOf(LogAction a) {
      final p = a.filePath;
      if (p == null || p.isEmpty) return null;
      return _normalizePathForCompare(p);
    }

    final List<Duration> diffs = [];
    final Map<String, List<DateTime>> pendingErrors = {};

    for (final a in actions) {
      if (!a.isExecuted || a.filePath == null) continue;
      final key = keyOf(a)!;

      if (a.status == ExecStatus.error) {
        (pendingErrors[key] ??= []).add(a.time);
      } else if (a.status == ExecStatus.success) {
        final queue = pendingErrors[key];
        if (queue != null && queue.isNotEmpty) {
          final errTime = queue.removeAt(0); // FIFO
          final diff = a.time.difference(errTime);
          if (!diff.isNegative) {
            diffs.add(diff);
          }
        }
      }
    }

    if (diffs.isEmpty) return null;
    final total = diffs.fold<int>(0, (s, d) => s + d.inMilliseconds);
    return Duration(milliseconds: (total / diffs.length).round());
  }

  static CodingPeriod _computeDominantCodingPeriod(DateTime start, DateTime end) {
    if (!end.isAfter(start)) {
      // Zero-length session: classify by the instant containing start.
      return _periodAt(start);
    }

    final Map<CodingPeriod, int> milli = {
      CodingPeriod.energetic: 0,
      CodingPeriod.ordinary: 0,
      CodingPeriod.nightOwl: 0,
      CodingPeriod.vampire: 0,
    };

    DateTime cursor = start;
    while (cursor.isBefore(end)) {
      final p = _periodAt(cursor);
      final boundary = _endOfCurrentPeriodWindow(cursor);
      final chunkEnd = boundary.isBefore(end) ? boundary : end;
      final chunkMs = chunkEnd.difference(cursor).inMilliseconds;
      milli[p] = milli[p]! + max(0, chunkMs);
      cursor = chunkEnd;
    }

    // Pick the period with the largest duration; tie-breaker: prefer the one that includes the end instant.
    CodingPeriod best = _periodAt(end);
    int bestMs = milli[best]!;
    for (final entry in milli.entries) {
      if (entry.value > bestMs) {
        best = entry.key;
        bestMs = entry.value;
      }
    }
    return best;
  }

  /// Determine period at a specific instant (local time).
  static CodingPeriod _periodAt(DateTime dt) {
    final h = dt.hour;
    final m = dt.minute;
    final s = dt.second;

    // Build comparable seconds since midnight.
    final sec = h * 3600 + m * 60 + s;
    final s05 = 5 * 3600;
    final s09 = 9 * 3600;
    final s17 = 17 * 3600;
    final s22 = 22 * 3600;

    if (sec >= s05 && sec < s09) return CodingPeriod.energetic;     // 05:00–09:00
    if (sec >= s09 && sec < s17) return CodingPeriod.ordinary;       // 09:00–17:00
    if (sec >= s17 && sec < s22) return CodingPeriod.nightOwl;       // 17:00–22:00
    return CodingPeriod.vampire;                                     // 22:00–05:00
  }

  /// Returns the end DateTime of the current period window that contains [dt].
  /// Windows (local):
  ///  - Vampire: 00:00–05:00
  ///  - Energetic: 05:00–09:00
  ///  - Ordinary: 09:00–17:00
  ///  - Night Owl: 17:00–22:00
  ///  - Vampire: 22:00–24:00 (continues to next day 05:00 across midnight)
  static DateTime _endOfCurrentPeriodWindow(DateTime dt) {
    final d0 = DateTime(dt.year, dt.month, dt.day);
    final t05 = d0.add(const Duration(hours: 5));
    final t09 = d0.add(const Duration(hours: 9));
    final t17 = d0.add(const Duration(hours: 17));
    final t22 = d0.add(const Duration(hours: 22));
    final t24 = d0.add(const Duration(days: 1)); // midnight next day

    if (dt.isBefore(t05)) return t05;      // Vampire (00–05) → ends at 05:00 today
    if (dt.isBefore(t09)) return t09;      // Energetic → 09:00
    if (dt.isBefore(t17)) return t17;      // Ordinary → 17:00
    if (dt.isBefore(t22)) return t22;      // Night Owl → 22:00
    // Vampire (22–24): we end window at midnight; loop will continue on next day.
    return t24;
  }

  /// Compute project name as the longest common unchanged path across all file paths
  /// seen in actions (Switch/Edit/Executed), ignoring drive letters (e.g., "C:").
  static String? _computeProjectName(List<LogAction> actions) {
    final paths = actions
        .map((a) => a.filePath?.trim())
        .where((p) => p != null && p!.isNotEmpty)
        .cast<String>()
        .toList();
    if (paths.isEmpty) return null;

    // Split into normalized segments and strip drive letters.
    final segLists = paths.map((p) => _segmentsWithoutDrive(p)).where((s) => s.isNotEmpty).toList();
    if (segLists.isEmpty) return null;

    // Longest common prefix (case-insensitive).
    List<String> prefix = List.of(segLists.first);
    for (int i = 1; i < segLists.length; i++) {
      final cur = segLists[i];
      final minLen = min(prefix.length, cur.length);
      int j = 0;
      for (; j < minLen; j++) {
        if (prefix[j].toLowerCase() != cur[j].toLowerCase()) break;
      }
      prefix = prefix.sublist(0, j);
      if (prefix.isEmpty) break;
    }

    if (prefix.isEmpty) return null;
    // Join with backslashes to reflect Windows style.
    return prefix.join(r'\');
  }
}

/// ===== Utility helpers =====

DateTime _parseFixedDateTime(String s) {
  // Expected "YYYY/MM/DD HH:MM:SS"
  final re = RegExp(r'^(\d{4})/(\d{2})/(\d{2}) (\d{2}):(\d{2}):(\d{2})$');
  final m = re.firstMatch(s.trim());
  if (m == null) {
    throw FormatException('Invalid date/time format: $s');
  }
  final year = int.parse(m.group(1)!);
  final month = int.parse(m.group(2)!);
  final day = int.parse(m.group(3)!);
  final hour = int.parse(m.group(4)!);
  final minute = int.parse(m.group(5)!);
  final second = int.parse(m.group(6)!);
  return DateTime(year, month, day, hour, minute, second);
}

String _formatHms(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60);
  final s = d.inSeconds.remainder(60);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(h)}:${two(m)}:${two(s)}';
}

String _normalizePathForCompare(String p) {
  return p.replaceAll('/', r'\').toLowerCase();
}

List<String> _segmentsWithoutDrive(String p) {
  var norm = p.replaceAll('/', r'\').trim();
  // Remove UNC leading "\\" as a single empty segment pair.
  while (norm.startsWith(r'\\')) {
    norm = norm.substring(2);
  }
  final parts = norm.split(RegExp(r'[\\]+')).where((e) => e.isNotEmpty).toList();
  if (parts.isEmpty) return parts;
  // Strip drive letter "C:" / "e:" at first segment if present.
  final first = parts.first;
  if (RegExp(r'^[a-zA-Z]:$').hasMatch(first)) {
    return parts.sublist(1);
  }
  return parts;
}
