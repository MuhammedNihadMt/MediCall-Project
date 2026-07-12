import 'package:flutter/material.dart';
import 'package:medicalll/view/welcome_view.dart';
import 'package:medicalll/view_model/appointment_viewmodel.dart';
import 'package:medicalll/view_model/auth_viewmodel.dart';
import 'package:medicalll/view_model/webrtc_viewmodel.dart';
import 'package:provider/provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => AppointmentViewModel()),
        ChangeNotifierProvider(create: (_) => WebRTCViewModel()),
      ],
      child: MaterialApp(
        title: 'MediCall Clinic Portal',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          useMaterial3: true,
        ),
        home: const WelcomeView(),
      ),
    );
  }
}