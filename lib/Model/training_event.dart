class TrainingEvent {
  final String idEvent;
  final String idTraining;
  final String trainingName;
  final String idTrainer;
  final String tglMulai;
  final String tglAkhir;
  final String lokasi;
  final String statusEvent;
  final int totalKaryawan;

  TrainingEvent({
    required this.idEvent,
    required this.idTraining,
    required this.trainingName,
    required this.idTrainer,
    required this.tglMulai,
    required this.tglAkhir,
    required this.lokasi,
    required this.statusEvent,
    required this.totalKaryawan,
  });

  factory TrainingEvent.fromJson(Map<String, dynamic> json) {
    return TrainingEvent(
      idEvent: json['id_event'],
      idTraining: json['id_training'],
      trainingName: json['training']?['nama_training'] ?? json['id_training'],
      idTrainer: json['id_trainer'],
      tglMulai: json['tgl_mulai'],
      tglAkhir: json['tgl_akhir'],
      lokasi: json['lokasi'],
      statusEvent: json['status_event'],
      totalKaryawan: json['total_karyawan'],
    );
  }
}
