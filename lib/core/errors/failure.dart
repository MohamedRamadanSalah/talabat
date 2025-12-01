// هذا الكلاس هو الأب لكل الأخطاء (Failures) في التطبيق
abstract class Failure {
  final String message;

  Failure(this.message);

  @override
  String toString() => message;
}

// ----------------------------------------------------
// أخطاء خاصة بخدمة الموقع (Geolocation Failures)
// ----------------------------------------------------

// 1. خطأ في الصلاحيات (Permission Denied)
class LocationPermissionFailure extends Failure {
  LocationPermissionFailure([String message = 'لم يتم منح صلاحية الوصول إلى الموقع.']) : super(message);
}

// 2. خطأ في تفعيل خدمة GPS (Service Disabled)
class LocationServiceFailure extends Failure {
  LocationServiceFailure([String message = 'يرجى تفعيل خدمة GPS/الموقع على جهازك.']) : super(message);
}

// 3. خطأ في جلب الموقع نفسه (Unable to get a position)
class LocationRetrieveFailure extends Failure {
  LocationRetrieveFailure([String message = 'تعذر الحصول على الموقع الحالي. يرجى المحاولة لاحقاً.']) : super(message);
}

// 4. خطأ عام غير متوقع (مثلاً، إذا كان إصدار الباكدج قديماً)
class GeneralLocationFailure extends Failure {
  GeneralLocationFailure([String message = 'حدث خطأ عام غير متوقع في خدمة الموقع.']) : super(message);
}