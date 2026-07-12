import 'package:flutter/material.dart';
import 'package:medicalll/model/appointment_model.dart';


class AppointmentViewModel extends ChangeNotifier {
 
  final AppointmentModel _appointment = AppointmentModel(
    id: "#MC-8293",
    patientName: "Anu",
    age: "28",
    phoneNumber: "+91 7034961654",
    dateTime: "Oct 24 • 10:15 AM",
    status: AppointmentStatus.unconfirmed,
    sessionNotes: "",
  );

  AppointmentModel get appointment => _appointment;

  void cancelAppointment() {
    _appointment.status = AppointmentStatus.cancelled;
    notifyListeners();
  }

  void confirmAppointment() {
    _appointment.status = AppointmentStatus.confirmed;
    notifyListeners();
  }

  void updateSessionNotes(String notes) {
    _appointment.sessionNotes = notes;
    notifyListeners();
  }
}