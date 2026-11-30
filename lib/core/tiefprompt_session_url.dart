class TiefPromptSessionUrl {
  final String sessionId;
  final String userIp;
  final int port;

  TiefPromptSessionUrl(this.sessionId, this.userIp, {this.port = 4213});

  @override
  String toString() {
    return "tiefprompt://$userIp:$port/$sessionId";
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TiefPromptSessionUrl) return false;
    return sessionId == other.sessionId &&
        userIp == other.userIp &&
        port == other.port;
  }

  @override
  int get hashCode => Object.hash(sessionId, userIp, port);
}
