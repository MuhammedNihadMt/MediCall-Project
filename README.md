# medicall

## 🚀 How to Run the App

### 1. System Requirements & Environment
* **Flutter SDK:** `>=3.0.0`
* **Dart SDK:** `>=3.0.0`
* **Target Hardware:** Run on a physical Android/iOS device or an emulator equipped with simulated camera and microphone access hooks.

### 2. Platform Permissions Configuration
Before running the WebRTC video streaming pipeline, ensure hardware channel allowances are initialized:

#### 🍏 iOS Setup (`ios/Runner/Info.plist`)
Add the following keys to allow access to the camera and microphone arrays:
```xml
<key>NSCameraUsageDescription</key>
<string>MediCall requires camera access for real-time telehealth video consultation.</string>
<key>NSMicrophoneUsageDescription</key>
<string>MediCall requires microphone access to transmit audio stream channels during appointments.</string>

<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.BLUETOOTH" android:maxSdkVersion="30" />

📦 WebRTC SDK / Packages Used

This project implements cross-platform hardware rendering using the following ecosystems:

flutter_webrtc (v0.12.4): The official wrapper package for the native WebRTC library. It handles core peer connection frameworks, device media streams (navigator.mediaDevices), and low-latency rendering bindings (RTCVideoRenderer).

provider (v6.1.2): Selected as the state management backbone to decoupling the user interface (Views) from business logic (ViewModels), maintaining a strict MVVM paradigm.

🧪 How to Test Video Calling

To bypass the immediate need for a live signaling server (e.g., WebSockets) during evaluation, the application employs a deterministic Local Loopback Simulation Architecture:

Log into the app and open the active patient card (Anu).

Change the state of the appointment from Unconfirmed to Confirmed.

Click the Start Video Call button to launch the Video Call View.

The Loopback Flow: The system initializes the hardware camera and attaches it to the localRenderer pipeline. Simultaneously, the application constructs a local RTCPeerConnection instance using public STUN parameters (stun:stun.l.google.com:19302).

The app feeds its local media stream directly back into the peer listener via an offer/answer exchange inside the client.

Verification: If working correctly, you will see your live camera view in the Remote View (the full screen background layer) as well as the Local View (the picture-in-picture floating layout), confirming that the media pipeline is successfully routing data through the WebRTC core.

Interact with the Mic Toggle, Camera Toggle, and End Call UI elements to confirm real-time audio/video track manipulation.


🛠️ What is Mocked

Authentication Data Stream (AuthViewModel): Implements an explicit network lag delay (1000ms) via asynchronous futures. Validates inputs dynamically (checks for a basic @ symbol and a password length $\ge 6$) and generates a simulated mock JWT session token.

Patient Metrics Database (AppointmentViewModel): Serves static card info corresponding directly to the custom client design blueprints (Anu, #MC-8293).

Signaling Channel (WebRTCViewModel): Avoids external WebSocket overhead by passing local RTCSessionDescription configurations back into itself on a single terminal endpoint.

📈 What Can Be Improved

External Signaling Server: Replace the local loopback simulation with a real-time communication broker (e.g., Socket.io, Firebase Cloud Firestore, or a custom WebSockets endpoint) to orchestrate cross-device handshakes between distinct doctor and patient instances.

Secure Storage Modules: Transition mock auth parameters into protected hardware vaults using packages like flutter_secure_storage to handle sensitive active JWT instances securely.

Remote Database Integration & Synchronization: Bind text input triggers within the session notes section to a debounced repository layer (e.g., using a repository pattern over standard REST APIs) to automatically persist clinical documentation to a centralized electronic health record (EHR) system.

Advanced WebRTC Error Handling: Introduce network connection listener flags to catch ICE connection drops, network handoffs (e.g., switching from Wi-Fi to cellular data), and resolution scaling problems.

