# الخطة القادمة للمشروع — خطوة بخطوة

> بناءً على طلبك: **نتجاهل حالياً موضوع exceptions والأمان المتقدم**، ونركّز على: الهيكلة، تنظيم الفيتشرز، توحيد state management، وفهم bootstrap.

---

## 1) شو تركز عليه أولاً؟ (بالترتيب)

### الخطوة 1: ثبّت "قالب موحّد" لكل Feature
الهدف: أي feature جديدة تنبنى بنفس الشكل بدون خربطة.

**اعتمد هذا القالب:**

```text
lib/features/<feature_name>/
  data/
    models/
    services/
    repositories/
  logic/
    cubit/
      <feature>_cubit.dart
      <feature>_state.dart
  view/
    pages/
    widgets/
```

**ليش مهم؟**
- سرعة أعلى بالتطوير.
- أي شخص جديد يفهم المشروع فوراً.
- أسهل بالاختبار لاحقاً.

---

### الخطوة 2: نظّف التسمية Naming مرة وحدة
الهدف: توحيد المسارات والأسماء.

**قواعد سريعة:**
- مجلدات وملفات: `lowercase_with_underscores`
- بدون شرطات `-` داخل أسماء المجلدات.
- أسماء features ثابتة: مثال `students`, `auth`, `master_data`.

**مثال تعديل:**
- `features/Master-data` → `features/master_data`
- `features/Students` → `features/students`

---

### الخطوة 3: خفّف `main.dart` (Bootstrap بسيط وواضح)
الهدف: `main.dart` يصير فقط نقطة تشغيل، وليس ملف ضخم.

**الترتيب المقترح:**
1. `main.dart`: فقط `runApp`.
2. `app.dart`: `MaterialApp` + routes/theme.
3. `app_bootstrap.dart`: تعريف كل providers/cubits والـ dependencies.

بهذا الشكل أي تعديل بالاعتماديات يصير بملف واحد بدل التشتت.

---

### الخطوة 4: وحّد state management (Bloc + Provider) بدون كسر المشروع
الهدف: نمنع التضارب بين الأدوات.

**الخيار العملي الآمن حالياً:**
- **Bloc/Cubit**: لكل business logic وحالات الشاشات.
- **Provider**: فقط لحقن dependencies (services/repositories/config).

يعني Provider يصير "حقن"، وBloc يصير "منطق".

---

### الخطوة 5: أضف test scaffolding بسيط (بدون تعقيد)
الهدف: تأسيس قاعدة قبل كتابة tests كثيرة.

**أضف هذه البنية:**

```text
test/
  features/
    auth/
      logic/
        auth_cubit_test.dart
    students/
      logic/
        students_cubit_test.dart
  helpers/
    mocks/
```

ثم ابدأ بـ 2–3 اختبارات لكل Cubit فقط (success/failure/loading).

---

## 2) شو أضيف ملفات داخل كل Feature؟

لكل Feature جديدة، ابدأ بـ **الحد الأدنى الإجباري**:

1. `data/models/<feature>_model.dart`
2. `data/services/<feature>_api_service.dart`
3. `logic/cubit/<feature>_state.dart`
4. `logic/cubit/<feature>_cubit.dart`
5. `view/pages/<feature>_page.dart`

**اختياري لكن مهم مع الوقت:**
- `data/repositories/<feature>_repository.dart` (يفصل الخدمة عن cubit).
- `view/widgets/` للمكونات المعاد استخدامها.

---

## 3) شو ناقص بالـ State Management حالياً؟

### الناقص الفعلي
1. حدود غير واضحة بين مسؤولية Provider وBloc.
2. مكان مركزي واحد لتعريف dependencies غير موجود بشكل نظيف.
3. نمط موحّد لإنشاء Cubits لكل feature غير ثابت.

### الحل العملي
- اعمل ملف مركزي للحقن: `lib/app_bootstrap.dart`.
- خلّي كل Cubit يستقبل dependencies عبر constructor فقط.
- ممنوع إنشاء services داخل الـ widgets.

---

## 4) كيف بوحّد Bloc وProvider بدون خربطة؟

### قاعدة واحدة احفظها
- **Provider = Dependency Injection فقط**
- **Bloc/Cubit = State + Business Logic**

### خطة تنفيذ تدريجية
1. لا تحذف أي شيء دفعة واحدة.
2. انقل تعريف services/repositories إلى bootstrap file.
3. خلّي كل feature تقرأ dependencies من provider وتبني cubit فوقها.
4. أي state logic موجود بWidget → انقله إلى Cubit.
5. بعد استقرار كل feature، راجع التكرارات واحذف الزائد.

بهذه الطريقة ما بصير breaking كبير ولا فوضى.

---

## 5) شو هو الـ Bootstrap ببساطة؟

**Bootstrap** يعني: ملف/طبقة تجهيز التطبيق قبل ما يشتغل.

عادة يتضمن:
1. إنشاء client (مثل Dio).
2. إنشاء services.
3. إنشاء repositories.
4. حقن cubits/providers.
5. تشغيل `App`.

**ليش مهم؟**
- يفصل الإقلاع عن الـ UI.
- يسهل الاختبار.
- يقلل التعقيد في `main.dart`.

---

## 6) خطة 14 يوم عملية (جاهزة للتنفيذ)

### الأيام 1–3
- توحيد naming للمجلدات الأساسية.
- إنشاء قالب feature موحّد.

### الأيام 4–6
- استخراج bootstrap من `main.dart`.
- ترتيب dependencies في مكان واحد.

### الأيام 7–10
- توحيد أسلوب state management حسب القاعدة (Provider حقن / Bloc منطق).
- تنظيف أي منطق داخل widgets.

### الأيام 11–14
- إضافة test scaffolding.
- كتابة أول مجموعة unit tests للـ auth/students cubits.

---

## 7) شو نعدّل الآن مباشرة؟ (To-Do فوري)

1. إنشاء `lib/app_bootstrap.dart`.
2. إنشاء `lib/app.dart`.
3. تبسيط `main.dart` ليصير minimal.
4. توحيد 2 features كعينة (`auth`, `students`) على القالب الجديد.
5. إضافة مجلد `test/` بالهيكل المقترح.

إذا أنجزت هالخمس نقاط، المشروع ينتقل فوراً من "مرتب جزئياً" إلى "مرتب مهني".
