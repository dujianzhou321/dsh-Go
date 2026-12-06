import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The launcher's 语音通话 shortcut, once the native chat is on screen:
/// [fire] bumps the counter, ChatScreen's listener starts a call with the
/// conversation it shows (the header's 语音通话 key). Nobody listens in web
/// mode: the tick is lost and the shortcut only opened the app.
class VoiceCallRequest extends Notifier<int> {
  @override
  int build() => 0;

  void fire() => state = state + 1;
}

final voiceCallRequestProvider = NotifierProvider<VoiceCallRequest, int>(VoiceCallRequest.new);
