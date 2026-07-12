import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:medicalll/view_model/webrtc_viewmodel.dart';
import 'package:provider/provider.dart';


class VideoCallView extends StatefulWidget {
  const VideoCallView({super.key});

  @override
  State<VideoCallView> createState() => _VideoCallViewState();
}

class _VideoCallViewState extends State<VideoCallView> {
  @override
  void initState() {
    super.initState();
    final webrtcVM = context.read<WebRTCViewModel>();
    webrtcVM.initRenderers().then((_) {
      webrtcVM.startCall();
    });
  }

  @override
  Widget build(BuildContext context) {
    final webrtcVM = context.watch<WebRTCViewModel>();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: webrtcVM.isConnectionActive 
                ? RTCVideoView(webrtcVM.remoteRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover)
                : const Center(child: Text("Connecting peer streams...", style: TextStyle(color: Colors.white))),
          ),
          Positioned(
            top: 48,
            right: 16,
            width: 120,
            height: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: Colors.black54,
                child: RTCVideoView(webrtcVM.localRenderer, mirror: true, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover),
              ),
            ),
          ),

       
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: webrtcVM.isMicOn ? Colors.white24 : Colors.red,
                  child: IconButton(
                    icon: Icon(webrtcVM.isMicOn ? Icons.mic : Icons.mic_off, color: Colors.white),
                    onPressed: () => webrtcVM.toggleMic(),
                  ),
                ),
                const SizedBox(width: 24),
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.red,
                  child: IconButton(
                    icon: const Icon(Icons.call_end, color: Colors.white, size: 28),
                    onPressed: () async {
                      await webrtcVM.endCall();
                      if (mounted) Navigator.pop(context);
                    },
                  ),
                ),
                const SizedBox(width: 24),
                CircleAvatar(
                  radius: 28,
                  backgroundColor: webrtcVM.isCamOn ? Colors.white24 : Colors.red,
                  child: IconButton(
                    icon: Icon(webrtcVM.isCamOn ? Icons.videocam : Icons.videocam_off, color: Colors.white),
                    onPressed: () => webrtcVM.toggleCamera(),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}