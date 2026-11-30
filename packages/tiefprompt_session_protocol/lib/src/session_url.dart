class TiefPromptSessionUrl {
  final String sessionId;
  final String userIp;
  final int port;

  TiefPromptSessionUrl(this.sessionId, this.userIp, {this.port = 4213});

  static TiefPromptSessionUrl? tryParse(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'tiefprompt' ||
        uri.host.isEmpty ||
        uri.port == 0 ||
        uri.pathSegments.isEmpty) {
      return null;
    }

    final sessionId = Uri.decodeComponent(uri.pathSegments.join('/'));
    if (sessionId.isEmpty) {
      return null;
    }

    return TiefPromptSessionUrl(sessionId, uri.host, port: uri.port);
  }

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
