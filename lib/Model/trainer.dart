class Trainer {
  final String idTrainer;
  final String namaTrainer;

  Trainer({
    required this.idTrainer,
    required this.namaTrainer,
  });

  factory Trainer.fromJson(Map<String, dynamic> json) {
    return Trainer(
      idTrainer: json['id_trainer'],
      namaTrainer: json['nama_trainer'],
    );
  }
}
