class TiefPromptSessionUrl {
  final String sessionId;
  final String userIp;

  TiefPromptSessionUrl(this.sessionId, this.userIp);

  @override
  String toString() {
    return "tiefprompt://$userIp/$sessionId";
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TiefPromptSessionUrl) return false;
    return sessionId == other.sessionId && userIp == other.userIp;
  }

  @override
  int get hashCode => Object.hash(sessionId, userIp);
}
