
class MedicalRecord {
  final String id;
  final String date;
  final String type; // 'Vaccination' | 'Checkup' | 'Surgery' | 'Other'
  final String title;
  final String? notes;
  final String? provider;
  final List<Map<String, String>>? attachments;
  final String? cost;
  final String? nextVisit;
  final bool? isVaccinationCert;

  MedicalRecord({
    required this.id,
    required this.date,
    required this.type,
    required this.title,
    this.notes,
    this.provider,
    this.attachments,
    this.cost,
    this.nextVisit,
    this.isVaccinationCert,
  });

    factory MedicalRecord.fromJson(Map<String, dynamic> json) {
    return MedicalRecord(
      id: json['id'],
      date: json['date'],
      type: json['type'],
      title: json['title'],
      notes: json['notes'],
      provider: json['provider'],
      attachments: (json['attachments'] as List?)?.map((e) => Map<String, String>.from(e)).toList(),
      cost: json['cost'],
      nextVisit: json['nextVisit'],
      isVaccinationCert: json['isVaccinationCert'],
    );
  }
}
