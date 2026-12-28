import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.fieldErrors = const {}});

  final String message;
  final int? statusCode;
  final Map<String, List<String>> fieldErrors;

  bool get isNetworkError => statusCode == null;

  @override
  String toString() => message;

  factory ApiException.fromDio(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return ApiException('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    }

    final status = e.response?.statusCode;
    final body = e.response?.data;
    if (body is Map<String, dynamic>) {
      final msg = body['message']?.toString() ?? 'Terjadi kesalahan pada server.';
      final rawErrors = body['errors'];
      final parsed = <String, List<String>>{};
      if (rawErrors is Map) {
        for (final entry in rawErrors.entries) {
          final val = entry.value;
          if (val is List) {
            parsed[entry.key.toString()] = val.map((x) => x.toString()).toList();
          }
        }
      }
      return ApiException(msg, statusCode: status, fieldErrors: parsed);
    }

    return ApiException(
      e.message ?? 'Permintaan gagal diproses (HTTP ${status ?? '-'}).',
      statusCode: status,
    );
  }
}
