class TiefPromptSessionUrl {
  final String sessionId;
  final String userIp;

  TiefPromptSessionUrl(this.sessionId, this.userIp);

  @override
  String toString() {
    return "tiefprompt://$userIp/$sessionId";
  }
}
