import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Base URL Laravel (sesuaikan dengan IP komputer dan port)
  static const String baseUrl = 'http://192.168.0.106:8000/api';

  // ==================== CALCULATE ====================
  // Method untuk melakukan perhitungan PPh 21 (dengan opsi publik)
  Future<Map<String, dynamic>> calculateTax({
    required double gajiPokok,
    required List<Map<String, dynamic>> tunjangan,
    required String risikoKerja,
    required String statusPerkawinan,
    required int jumlahTanggungan,
    required bool gabungIstri,
    required List<Map<String, dynamic>> biayaHidup,
    required int userId,
    bool isPublic = false, // apakah hasil boleh dilihat publik
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/calculate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'gaji_pokok': gajiPokok,
        'tunjangan': tunjangan,
        'risiko_kerja': risikoKerja,
        'status_perkawinan': statusPerkawinan,
        'jumlah_tanggungan': jumlahTanggungan,
        'gabung_istri': gabungIstri,
        'biaya_hidup': biayaHidup,
        'user_id': userId,
        'is_public': isPublic,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal menghitung pajak: ${response.statusCode}');
    }
  }

  // ==================== HISTORY PRIVAT ====================
  // Method untuk mengambil riwayat perhitungan milik sendiri
  Future<List<dynamic>> getHistory(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/history/$userId'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengambil riwayat: ${response.statusCode}');
    }
  }

  // ==================== HISTORY PUBLIK ====================
  // Method untuk mengambil histori publik (semua user yang set is_public = true)
  // Mendukung sorting: sortBy = 'no', 'nama', 'gaji', 'PPh Terutang sebulan', 'total tabungan', 'kategori tabungan'
  // sortDirection = 'asc' atau 'desc'
  Future<Map<String, dynamic>> getPublicHistory({
    int perPage = 15,
    String sortBy = 'no',
    String sortDirection = 'desc',
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/public-history?per_page=$perPage&sort_by=$sortBy&sort_direction=$sortDirection'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // mengembalikan data pagination
    } else {
      throw Exception('Gagal mengambil histori publik: ${response.statusCode}');
    }
  }

  // ==================== UPDATE ====================
  // Method untuk update data perhitungan
  Future<Map<String, dynamic>> updateCalculation({
    required int id,
    required double gajiPokok,
    required List<Map<String, dynamic>> tunjangan,
    required String risikoKerja,
    required String statusPerkawinan,
    required int jumlahTanggungan,
    required bool gabungIstri,
    required List<Map<String, dynamic>> biayaHidup,
    required bool isPublic,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/update/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'gaji_pokok': gajiPokok,
        'tunjangan': tunjangan,
        'risiko_kerja': risikoKerja,
        'status_perkawinan': statusPerkawinan,
        'jumlah_tanggungan': jumlahTanggungan,
        'gabung_istri': gabungIstri,
        'biaya_hidup': biayaHidup,
        'is_public': isPublic,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal update data: ${response.statusCode}');
    }
  }

  // ==================== DELETE ====================
  // Method untuk menghapus data perhitungan
  Future<void> deleteCalculation(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/delete/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal hapus data: ${response.statusCode}');
    }
  }
}