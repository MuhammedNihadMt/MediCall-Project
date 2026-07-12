import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class WebRTCViewModel extends ChangeNotifier {
  RTCVideoRenderer localRenderer = RTCVideoRenderer();
  RTCVideoRenderer remoteRenderer = RTCVideoRenderer();
  
  MediaStream? _localStream;
  RTCPeerConnection? _peerConnection;

  bool _isMicOn = true;
  bool _isCamOn = true;
  bool _isConnectionActive = false;

  bool get isMicOn => _isMicOn;
  bool get isCamOn => _isCamOn;
  bool get isConnectionActive => _isConnectionActive;

  Future<void> initRenderers() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();
  }

  Future<void> startCall() async {
    final Map<String, dynamic> mediaConstraints = {
      'audio': true,
      'video': {
        'mandatory': {
          'minWidth': '640', 
          'minHeight': '480',
          'minFrameRate': '30',
        },
        'facingMode': 'user',
        'optional': [],
      }
    };

    try {
      _localStream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
      localRenderer.srcObject = _localStream;
      notifyListeners();

      // Setup clean architecture local loopback peer connection to safely simulate a full active call loop
      Map<String, dynamic> configuration = {
        "iceServers": [{"url": "stun:stun.l.google.com:19302"}]
      };

      _peerConnection = await createPeerConnection(configuration);
      
      _localStream!.getTracks().forEach((track) {
        _peerConnection!.addTrack(track, _localStream!);
      });

      _peerConnection!.onTrack = (RTCTrackEvent event) {
        if (event.streams.isNotEmpty) {
          remoteRenderer.srcObject = event.streams[0];
          _isConnectionActive = true;
          notifyListeners();
        }
      };

      // Create Loopback simulation offer/answer safely inside the client
      RTCSessionDescription offer = await _peerConnection!.createOffer();
      await _peerConnection!.setLocalDescription(offer);
      await _peerConnection!.setRemoteDescription(offer);
      
    } catch (e) {
      debugPrint("WebRTC Initialization Failure Exception: $e");
    }
  }

  void toggleMic() {
    if (_localStream != null) {
      _isMicOn = !_isMicOn;
      _localStream!.getAudioTracks().forEach((track) {
        track.enabled = _isMicOn;
      });
      notifyListeners();
    }
  }

  void toggleCamera() {
    if (_localStream != null) {
      _isCamOn = !_isCamOn;
      _localStream!.getVideoTracks().forEach((track) {
        track.enabled = _isCamOn;
      });
      notifyListeners();
    }
  }

  Future<void> endCall() async {
    _localStream?.getTracks().forEach((track) => track.stop());
    await _peerConnection?.close();
    _localStream = null;
    _peerConnection = null;
    localRenderer.srcObject = null;
    remoteRenderer.srcObject = null;
    _isConnectionActive = false;
    notifyListeners();
  }

  @override
  void dispose() {
    localRenderer.dispose();
    remoteRenderer.dispose();
    super.dispose();
  }
}