enum AppointmentStatus { confirmed, unconfirmed, cancelled }

class AppointmentModel {
  final String id;
  final String patientName;
  final String age;
  final String phoneNumber;
  final String dateTime;
  AppointmentStatus status;
  String sessionNotes;

  AppointmentModel({
    required this.id,
    required this.patientName,
    required this.age,
    required this.phoneNumber,
    required this.dateTime,
    required this.status,
    this.sessionNotes = '',
  });
}