import 'package:dio/dio.dart';

class ApiErrorHandler {
  static String parseDioError(DioException error) {
    final data = error.response?.data;
    if (data is Map<String, dynamic>) {
      final detail = data['detail'];
      if (detail is String && detail.trim().isNotEmpty) {
        return detail;
      }
      if (detail is List && detail.isNotEmpty) {
        return detail.first.toString();
      }
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة الاتصال بالخادم';
      case DioExceptionType.connectionError:
        return 'تعذر الاتصال بالخادم. تأكدي من تشغيل FastAPI وصحة الرابط';
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        if (code == 401) return 'انتهت الجلسة أو بيانات الدخول غير صحيحة';
        if (code == 404) return 'العنصر المطلوب غير موجود';
        return 'حدث خطأ من الخادم ($code)';
      default:
        return error.message ?? 'حدث خطأ غير متوقع في الشبكة';
    }
  }
}