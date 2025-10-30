class TransaksiModel {
  final int? idtransak;
  final int idpel;
  final int idkue;
  final int quantity;
  final String tanggal;
  final String status;
  final double totalprice;
  final double latitude;
  final double longitude;

  TransaksiModel({
    this.idtransak,
    required this.idkue,
    required this.idpel,
    required this.quantity,
    required this.tanggal,
    required this.status,
    required this.totalprice,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'idpel': idpel,
      'idkue': idkue,
      'quantity': quantity,
      'tanggal': tanggal,
      'status': status,
      'totalprice': totalprice,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  static TransaksiModel fromMap(Map<String, dynamic> map) {
    return TransaksiModel(
      idtransak: map['idtransak'],
      idpel: map['idpel'],
      idkue: map['idkue'],
      quantity: map['quantity'],
      tanggal: map['tanggal'],
      status: map['status'],
      totalprice: map['totalprice'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}
