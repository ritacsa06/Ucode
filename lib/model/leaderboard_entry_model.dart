class LeaderboardEntry {
  final String username;
  final String? avatar;
  final int xp;

  const LeaderboardEntry({
    required this.username,
    required this.avatar,
    required this.xp,
  });

  factory LeaderboardEntry.fromMap(Map<String, dynamic> map) {
    return LeaderboardEntry(
      username: map['users']['username'] as String,
      avatar: map['users']['avatar'] as String?,
      xp: map['xp'] as int,
    );
  }
}
