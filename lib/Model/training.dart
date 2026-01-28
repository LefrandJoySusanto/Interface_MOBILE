class Training {
  final String idTraining;
  final String namaTraining;

  Training({
    required this.idTraining,
    required this.namaTraining,
  });

  factory Training.fromJson(Map<String, dynamic> json) {
    return Training(
      idTraining: json['id_training'].toString(),
      namaTraining: json['nama_training'],
    );
  }
}
