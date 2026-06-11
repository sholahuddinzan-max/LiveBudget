class TaxCalculation {
  final int id;
  final int userId;
  final double gajiPokok;
  final String risikoKerja;
  final String statusPerkawinan;
  final int jumlahTanggungan;
  final bool gabungIstri;
  final double penghasilanBrutoPerBulan;
  final double penghasilanNetoPerBulan;
  final double penghasilanNetoPerTahun;
  final double ptkp;
  final double penghasilanKenaPajak;
  final double pphTerutangSetahun;
  final double pphTerutangSebulan;
  final double gajiBersihSetelahPajak;
  final bool isPublic;
  final double totalSavings;
  final String savingsCategory;
  final DateTime createdAt;
  final DateTime updatedAt;

  TaxCalculation({
    required this.id,
    required this.userId,
    required this.gajiPokok,
    required this.risikoKerja,
    required this.statusPerkawinan,
    required this.jumlahTanggungan,
    required this.gabungIstri,
    required this.penghasilanBrutoPerBulan,
    required this.penghasilanNetoPerBulan,
    required this.penghasilanNetoPerTahun,
    required this.ptkp,
    required this.penghasilanKenaPajak,
    required this.pphTerutangSetahun,
    required this.pphTerutangSebulan,
    required this.gajiBersihSetelahPajak,
    required this.isPublic,
    required this.totalSavings,
    required this.savingsCategory,
    required this.createdAt,
    required this.updatedAt,
  });

  // Factory untuk mengubah JSON dari API menjadi objek TaxCalculation
  factory TaxCalculation.fromJson(Map<String, dynamic> json) {
    return TaxCalculation(
      id: json['id'],
      userId: json['user_id'],
      gajiPokok: _toDouble(json['gaji_pokok']),
      risikoKerja: json['risiko_kerja'],
      statusPerkawinan: json['status_perkawinan'],
      jumlahTanggungan: json['jumlah_tanggungan'],
      gabungIstri: json['gabung_istri'] == 1,
      penghasilanBrutoPerBulan: _toDouble(json['penghasilan_bruto_per_bulan']),
      penghasilanNetoPerBulan: _toDouble(json['penghasilan_neto_per_bulan']),
      penghasilanNetoPerTahun: _toDouble(json['penghasilan_neto_per_tahun']),
      ptkp: _toDouble(json['ptkp']),
      penghasilanKenaPajak: _toDouble(json['penghasilan_kena_pajak']),
      pphTerutangSetahun: _toDouble(json['pph_terutang_setahun']),
      pphTerutangSebulan: _toDouble(json['pph_terutang_sebulan']),
      gajiBersihSetelahPajak: _toDouble(json['gaji_bersih_setelah_pajak']),
      isPublic: json['is_public'] == 1,
      totalSavings: _toDouble(json['total_savings']),
      savingsCategory: json['savings_category'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // Helper untuk konversi ke double (menangani null atau int)
  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    return value.toDouble();
  }

  // Method untuk mengubah objek menjadi JSON (saat update ke API)
  Map<String, dynamic> toJson() {
    return {
      'gaji_pokok': gajiPokok,
      'risiko_kerja': risikoKerja,
      'status_perkawinan': statusPerkawinan,
      'jumlah_tanggungan': jumlahTanggungan,
      'gabung_istri': gabungIstri ? 1 : 0,
      'is_public': isPublic ? 1 : 0,
    };
  }

  // Copy with (untuk update data secara immutabel)
  TaxCalculation copyWith({
    int? id,
    int? userId,
    double? gajiPokok,
    String? risikoKerja,
    String? statusPerkawinan,
    int? jumlahTanggungan,
    bool? gabungIstri,
    double? penghasilanBrutoPerBulan,
    double? penghasilanNetoPerBulan,
    double? penghasilanNetoPerTahun,
    double? ptkp,
    double? penghasilanKenaPajak,
    double? pphTerutangSetahun,
    double? pphTerutangSebulan,
    double? gajiBersihSetelahPajak,
    bool? isPublic,
    double? totalSavings,
    String? savingsCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TaxCalculation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      gajiPokok: gajiPokok ?? this.gajiPokok,
      risikoKerja: risikoKerja ?? this.risikoKerja,
      statusPerkawinan: statusPerkawinan ?? this.statusPerkawinan,
      jumlahTanggungan: jumlahTanggungan ?? this.jumlahTanggungan,
      gabungIstri: gabungIstri ?? this.gabungIstri,
      penghasilanBrutoPerBulan: penghasilanBrutoPerBulan ?? this.penghasilanBrutoPerBulan,
      penghasilanNetoPerBulan: penghasilanNetoPerBulan ?? this.penghasilanNetoPerBulan,
      penghasilanNetoPerTahun: penghasilanNetoPerTahun ?? this.penghasilanNetoPerTahun,
      ptkp: ptkp ?? this.ptkp,
      penghasilanKenaPajak: penghasilanKenaPajak ?? this.penghasilanKenaPajak,
      pphTerutangSetahun: pphTerutangSetahun ?? this.pphTerutangSetahun,
      pphTerutangSebulan: pphTerutangSebulan ?? this.pphTerutangSebulan,
      gajiBersihSetelahPajak: gajiBersihSetelahPajak ?? this.gajiBersihSetelahPajak,
      isPublic: isPublic ?? this.isPublic,
      totalSavings: totalSavings ?? this.totalSavings,
      savingsCategory: savingsCategory ?? this.savingsCategory,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}