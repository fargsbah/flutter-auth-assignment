# Auth Assignment | تكليف المصادقة في Flutter

مشروع تعليمي منظم وفق MVC + Repository، دون أي حزم لإدارة الحالة.

## الشاشات المطلوبة
1. تسجيل الدخول `LoginPage`
2. إنشاء الحساب `RegisterPage`
3. استعادة كلمة المرور `ForgotPasswordPage`
4. تعيين كلمة المرور الجديدة `ResetPasswordPage`

توجد صفحة تأكيد خامسة صغيرة بعد تسجيل الدخول (`HomePage`) لإظهار اكتمال التدفق.

## المعمارية
- `screens/`: الواجهات وعناصر الإدخال والتنقل.
- `controllers/auth_controller.dart`: حالات المصادقة، التحميل، الأخطاء، والاتصال بالمستودع المجرد.
- `repositories/auth_repository.dart`: عقد مجرد قابل للاستبدال.
- `repositories/demo_auth_repository.dart`: تنفيذ محلي تجريبي.
- `utils/validators.dart`: التحقق المستقل، ويستخدم أيضًا داخل Controller قبل الوصول للمستودع.
- `models/auth_user.dart`: نموذج بيانات المستخدم.

## التشغيل
1. ثبّت Flutter SDK.
2. أنشئ مشروع Flutter عاديًا باسم `auth_assignment` باستخدام `flutter create auth_assignment` إذا كنت تحتاج ملفات المنصات (`android`, `ios`, `web`).
3. انسخ مجلد `lib` و`test` وملفي `pubspec.yaml` و`analysis_options.yaml` من هذا التسليم إلى المشروع.
4. نفذ `flutter pub get` ثم `flutter run`.
5. للاختبارات: `flutter test`.

## حساب التجربة
- البريد: `student@example.com`
- كلمة المرور: `Demo@12345`
- رمز إعادة التعيين التجريبي: `123456`

## تنبيه أمني مهم
هذا **عرض تعليمي فقط**. الحسابات وكلمات المرور مخزنة في الذاكرة بصيغة نصية، والرمز ثابت ولا يُرسل عبر البريد. البيانات تضيع عند إعادة تشغيل التطبيق. لا تستخدم هذا المستودع في تطبيق حقيقي. للإنتاج استخدم خدمة مصادقة آمنة، تجزئة كلمات المرور على الخادم، رموزًا قصيرة الصلاحية أحادية الاستخدام، تحديد معدل المحاولات، وإدارة جلسات آمنة. تحقق من المدخلات على الخادم أيضًا.

## تغطية التكليف
- أربع شاشات مترابطة ✅
- AuthController extends ChangeNotifier ✅
- AuthRepository abstract ✅
- Validators مستقل ✅
- معالجة loading / success / error ✅
- فصل الواجهة عن مصدر البيانات ✅
- اختبارات وحدات أساسية ✅

## مصادر فنية
- https://docs.flutter.dev/learn/pathway/tutorial/change-notifier
- https://docs.flutter.dev/cookbook/forms/validation
