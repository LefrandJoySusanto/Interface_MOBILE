class EventDetail {
  final String idEvent;
  final String trainingName;
  final String trainerName;
  final String tglMulai;
  final String tglAkhir;
  final String lokasi;
  final String statusEvent;
  final List<EmployeeDetail> employees;

  EventDetail({
    required this.idEvent,
    required this.trainingName,
    required this.trainerName,
    required this.tglMulai,
    required this.tglAkhir,
    required this.lokasi,
    required this.statusEvent,
    required this.employees,
  });

  factory EventDetail.fromJson(Map<String, dynamic> json) {
    return EventDetail(
      idEvent: json['id_event'],
      trainingName: json['training']['nama_training'],
      trainerName: json['trainer']['nama_trainer'],
      tglMulai: json['tgl_mulai'],
      tglAkhir: json['tgl_akhir'],
      lokasi: json['lokasi'],
      statusEvent: json['status_event'],
      employees: (json['details'] as List)
          .map((e) => EmployeeDetail.fromJson(e))
          .toList(),
    );
  }
}

class EmployeeDetail {
  final String idEmployee;
  final String name;


  EmployeeDetail({
    required this.idEmployee,
    required this.name,
  });

  factory EmployeeDetail.fromJson(Map<String, dynamic> json) {
    return EmployeeDetail(
      idEmployee: json['id_employee'],
      name: json['employee']['nama_employee'],
    );
  }
}
