enum NotificationType {
  appointmentBooked('appointment_booked'),
  appointmentCancelled('appointment_cancelled'),
  appointmentCompleted('appointment_completed'),
  reviewSubmitted('review_submitted'),
  appointmentReminder24h('appointment_reminder_24h'),
  appointmentReminder1h('appointment_reminder_1h'),
  doctorDeactivated('doctor_deactivated'),
  dailyAppointmentsSummary('daily_appointments_summary'),
  unknown('unknown');

  const NotificationType(this.value);

  final String value;

  static NotificationType fromValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return NotificationType.unknown;
    }

    final normalized = value.trim();
    for (final type in NotificationType.values) {
      if (type.value == normalized) {
        return type;
      }
    }

    return NotificationType.unknown;
  }

  bool get isAppointmentEvent => switch (this) {
    NotificationType.appointmentBooked ||
    NotificationType.appointmentCancelled ||
    NotificationType.appointmentCompleted ||
    NotificationType.reviewSubmitted ||
    NotificationType.appointmentReminder24h ||
    NotificationType.appointmentReminder1h ||
    NotificationType.doctorDeactivated => true,
    NotificationType.dailyAppointmentsSummary ||
    NotificationType.unknown => false,
  };
}
