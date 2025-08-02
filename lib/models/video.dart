class VideoModel {
  final String id;
  final String filename;
  final String filePath;
  final Duration duration;
  final DateTime recordedAt;
  final int fileSize;

  VideoModel({
    required this.id,
    required this.filename,
    required this.filePath,
    required this.duration,
    required this.recordedAt,
    required this.fileSize,
  });

  VideoModel copyWith({
    String? id,
    String? filename,
    String? filePath,
    Duration? duration,
    DateTime? recordedAt,
    int? fileSize,
  }) {
    return VideoModel(
      id: id ?? this.id,
      filename: filename ?? this.filename,
      filePath: filePath ?? this.filePath,
      duration: duration ?? this.duration,
      recordedAt: recordedAt ?? this.recordedAt,
      fileSize: fileSize ?? this.fileSize,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'filename': filename,
      'filePath': filePath,
      'duration': duration.inMilliseconds,
      'recordedAt': recordedAt.millisecondsSinceEpoch,
      'fileSize': fileSize,
    };
  }

  factory VideoModel.fromMap(Map<String, dynamic> map) {
    return VideoModel(
      id: map['id'],
      filename: map['filename'],
      filePath: map['filePath'],
      duration: Duration(milliseconds: map['duration']),
      recordedAt: DateTime.fromMillisecondsSinceEpoch(map['recordedAt']),
      fileSize: map['fileSize'],
    );
  }

  String get formattedDuration {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return '${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds';
  }

  String get formattedDate {
    return '${recordedAt.year} ${_getMonthName(recordedAt.month)} ${recordedAt.day.toString().padLeft(2, '0')} - ${recordedAt.hour.toString().padLeft(2, '0')}:${recordedAt.minute.toString().padLeft(2, '0')}:${recordedAt.second.toString().padLeft(2, '0')}';
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  String get fileSizeFormatted {
    if (fileSize < 1024) return '${fileSize}B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)}KB';
    if (fileSize < 1024 * 1024 * 1024) return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(fileSize / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }
}
