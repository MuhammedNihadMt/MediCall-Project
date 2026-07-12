import 'package:flutter/material.dart';
import 'package:medicalll/model/appointment_model.dart';
import 'package:medicalll/view_model/appointment_viewmodel.dart';
import 'package:provider/provider.dart';
import 'video_call_view.dart';

class AppointmentDetailView extends StatefulWidget {
  const AppointmentDetailView({super.key});

  @override
  State<AppointmentDetailView> createState() => _AppointmentDetailViewState();
}

class _AppointmentDetailViewState extends State<AppointmentDetailView> {
  final _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final appVM = context.watch<AppointmentViewModel>();
    final apt = appVM.appointment;
    _notesController.text = apt.sessionNotes;

    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1),
      appBar: AppBar(title: const Text("Appointment Data Card"), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(radius: 46, child: Icon(Icons.person, size: 40)),
                const SizedBox(height: 16),
                Text(apt.patientName, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF134E5E))),
                Text(apt.id, style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w500)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Age: ${apt.age}", style: const TextStyle(fontSize: 16)),
                    Text("Phone: ${apt.phoneNumber}", style: const TextStyle(fontSize: 16)),
                  ],
                ),
                const Divider(height: 32),
                const Text("SCHEDULED FOR", style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text(apt.dateTime, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF134E5E))),
                const SizedBox(height: 16),
                const Text("CURRENT STATUS", style: TextStyle(fontSize: 12, color: Colors.grey)),
                Chip(
                  label: Text(apt.status.name.toUpperCase()),
                  backgroundColor: apt.status == AppointmentStatus.confirmed ? Colors.green.shade100 : Colors.amber.shade100,
                ),
                const SizedBox(height: 24),

               
                if (apt.status == AppointmentStatus.unconfirmed) ...[
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: const Size(double.infinity, 46)),
                    onPressed: () => appVM.confirmAppointment(),
                    child: const Text("Confirm Appointment", style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, minimumSize: const Size(double.infinity, 46)),
                    onPressed: () => appVM.cancelAppointment(),
                    child: const Text("Cancel Appointment", style: TextStyle(color: Colors.white)),
                  ),
                ],
                if (apt.status == AppointmentStatus.confirmed) ...[
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade700, minimumSize: const Size(double.infinity, 50)),
                    icon: const Icon(Icons.video_call, color: Colors.white),
                    label: const Text("Start Video Call", style: TextStyle(color: Colors.white, fontSize: 16)),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoCallView()));
                    },
                  ),
                ],
                const Divider(height: 40),
                
               
                CrossAxisAlignment.start.padding(0),
                const Text("Session Consultation Notes", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: "Write clinical metrics, diagnoses here..."),
                  onChanged: (text) => appVM.updateSessionNotes(text),
                ),
                const SizedBox(height: 10),
                Text("Saved Note Auto-view State: ${apt.sessionNotes.isEmpty ? '[Empty]' : apt.sessionNotes}", style: const TextStyle(fontSize: 12, color: Colors.blueGrey, fontStyle: FontStyle.italic))
              ],
            ),
          ),
        ),
      ),
    );
  }
}


extension on CrossAxisAlignment {
  Widget padding(double val) => const SizedBox.shrink();
}